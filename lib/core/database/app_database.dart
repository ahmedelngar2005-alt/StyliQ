import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'db_schema.dart';

/// Central SQLite database manager for StyliQ.
///
/// Handles database initialization, foreign-key enforcement, schema versioning,
/// v1 -> v2 migrations, transactions, and initial starter data seeding.
class AppDatabase {
  AppDatabase({
    DatabaseFactory? databaseFactory,
    this._overridePath,
    this._seedDefaults = true,
  }) : _customFactory = databaseFactory;

  static final AppDatabase instance = AppDatabase();

  final DatabaseFactory? _customFactory;
  final String? _overridePath;
  final bool _seedDefaults;

  Database? _db;
  Future<void>? _initFuture;
  static bool _ffiInitialized = false;

  bool get isInitialized => _db != null && _db!.isOpen;

  Database get db {
    final current = _db;
    if (current == null || !current.isOpen) {
      throw StateError(
        'AppDatabase is not initialized. Call await AppDatabase.init() first.',
      );
    }
    return current;
  }

  /// Ensures the SQLite database is opened, migrated, and seeded.
  /// Safe to call multiple times concurrently.
  Future<void> init() {
    if (_db != null && _db!.isOpen) return Future.value();
    _initFuture ??= _openDatabase();
    return _initFuture!;
  }

  Future<void> _openDatabase() async {
    try {
      final factory = _resolveFactory();
      final dbPath = await _resolvePath(factory);

      _db = await factory.openDatabase(
        dbPath,
        options: OpenDatabaseOptions(
          version: DbSchema.currentVersion,
          onConfigure: (db) async {
            await db.execute('PRAGMA foreign_keys = ON');
          },
          onCreate: (db, version) async {
            await _createLatestSchema(db);
            if (_seedDefaults) {
              await _seedInitialData(db);
            }
          },
          onUpgrade: (db, oldVersion, newVersion) async {
            await _migrate(db, oldVersion, newVersion);
          },
        ),
      );
    } catch (_) {
      _initFuture = null;
      rethrow;
    }
  }

  DatabaseFactory _resolveFactory() {
    if (_customFactory != null) return _customFactory;
    if (!kIsWeb &&
        (Platform.isWindows || Platform.isLinux || Platform.isMacOS)) {
      if (!_ffiInitialized) {
        sqfliteFfiInit();
        _ffiInitialized = true;
      }
      if (Platform.environment.containsKey('FLUTTER_TEST')) {
        return databaseFactoryFfiNoIsolate;
      }
      return databaseFactoryFfi;
    }
    return databaseFactory;
  }

  Future<String> _resolvePath(DatabaseFactory factory) async {
    if (_overridePath != null) {
      if (_overridePath != inMemoryDatabasePath) {
        final parent = Directory(p.dirname(_overridePath));
        if (!parent.existsSync()) {
          parent.createSync(recursive: true);
        }
      }
      return _overridePath;
    }
    if (!kIsWeb && Platform.environment.containsKey('FLUTTER_TEST')) {
      return inMemoryDatabasePath;
    }
    final dir = await factory.getDatabasesPath();
    return p.join(dir, DbSchema.databaseName);
  }

  Future<void> _createLatestSchema(Database db) async {
    for (final sql in DbSchema.v1Statements) {
      await db.execute(sql);
    }
    await _applyV2Additions(db);
    await _applyV3Additions(db);
  }

  Future<void> _migrate(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2 && newVersion >= 2) {
      await _applyV2Additions(db);
    }
    if (oldVersion < 3 && newVersion >= 3) {
      await _applyV3Additions(db);
    }
  }

  /// v3: every account owns its rows. `firebase_uid` links a Firebase user to
  /// its local profile; `mood` and `style_onboarding_completed` live on the
  /// style profile.
  Future<void> _applyV3Additions(Database db) async {
    await _ensureColumn(db, DbSchema.userProfile, 'firebase_uid', 'TEXT');
    await _ensureColumn(
      db,
      DbSchema.styleProfile,
      'mood',
      "TEXT NOT NULL DEFAULT 'Confident'",
    );
    await _ensureColumn(
      db,
      DbSchema.styleProfile,
      'style_onboarding_completed',
      'INTEGER NOT NULL DEFAULT 0',
    );
    for (final sql in DbSchema.v3Indexes) {
      await db.execute(sql);
    }
  }

  Future<void> _applyV2Additions(Database db) async {
    await _ensureColumn(
      db,
      DbSchema.userProfile,
      'membership_tier',
      "TEXT NOT NULL DEFAULT 'ATELIER SALON MEMBER'",
    );
    await _ensureColumn(
      db,
      DbSchema.clothingItems,
      'wear_count',
      'INTEGER NOT NULL DEFAULT 0',
    );
    await _ensureColumn(
      db,
      DbSchema.clothingItems,
      'care_notes',
      "TEXT NOT NULL DEFAULT ''",
    );

    for (final sql in DbSchema.v2Tables) {
      await db.execute(sql);
    }
    for (final sql in DbSchema.v2Indexes) {
      await db.execute(sql);
    }
  }

  Future<void> _ensureColumn(
    Database db,
    String table,
    String column,
    String definition,
  ) async {
    final cols = await db.rawQuery('PRAGMA table_info($table)');
    final exists = cols.any((row) => row['name'] == column);
    if (!exists) {
      await db.execute('ALTER TABLE $table ADD COLUMN $column $definition');
    }
  }

  /// Runs [action] inside an atomic SQLite transaction.
  Future<T> transaction<T>(Future<T> Function(Transaction txn) action) async {
    await init();
    return db.transaction(action);
  }

  /// Seeds starter categories, default profile, style profile, starter
  /// wardrobe items, curated outfits, and initial notifications if empty.
  Future<void> _seedInitialData(Database db) async {
    final now = DateTime.now().toIso8601String();

    await db.transaction((txn) async {
      // 1. Default user profile (only if table is empty)
      final userCount = Sqflite.firstIntValue(
            await txn.rawQuery('SELECT COUNT(*) FROM ${DbSchema.userProfile}'),
          ) ??
          0;
      int userId = 1;
      if (userCount == 0) {
        userId = await txn.insert(DbSchema.userProfile, {
          'name': 'Alexandra Vance',
          'handle': '@alexandravance',
          'email': 'alexandra.vogue@atelier.com',
          'phone': '+1 (555) 382-9014',
          'styling_bias': 'Feminine',
          'city': 'Paris, France',
          'avatar_path': null,
          'membership_tier': 'ATELIER SALON MEMBER',
          'is_guest': 0,
          'is_authenticated': 0,
          'created_at': now,
          'updated_at': now,
        });
      }

      // 2. Default style profile
      final styleCount = Sqflite.firstIntValue(
            await txn.rawQuery('SELECT COUNT(*) FROM ${DbSchema.styleProfile}'),
          ) ??
          0;
      if (styleCount == 0) {
        await txn.insert(DbSchema.styleProfile, {
          'user_id': userId,
          'preferred_styles_json':
              jsonEncode(['Casual', 'Minimal', 'Classic', 'Elegant']),
          'preferred_fits_json': jsonEncode([
            'Relaxed Tailored',
            'Oversized Knitwear',
            'High-Waisted Structured',
          ]),
          'preferred_colors_json': jsonEncode([
            'Camel Tan',
            'Cream / Ivory',
            'Charcoal',
            'Deep Navy',
            'Warm Olive',
            'Burgundy',
          ]),
          'avoided_colors_json': jsonEncode([
            'Neon Orange',
            'Electric Lime',
            'Fuchsia Pink',
          ]),
          'favorite_categories_json': jsonEncode([
            'Trench Coats & Blazers',
            'Silk Blouses',
            'Pleated Trousers',
            'Minimal Footwear',
            'Leather Tote Bags',
          ]),
          'formality_level': 'Smart Casual',
          'climate_rigidity': 'Balanced',
          'silhouette_volume': 'Relaxed',
          'stylist_directives': '',
          'selected_occasion': 'Work & Executive',
          'atmospheric_filter_enabled': 1,
          'moodboard_image_paths_json': jsonEncode(<String>[]),
          'updated_at': now,
        });
      }

      // 3. Categories & Subcategories
      final catCount = Sqflite.firstIntValue(
            await txn.rawQuery(
              'SELECT COUNT(*) FROM ${DbSchema.clothingCategories}',
            ),
          ) ??
          0;
      final categoryIds = <String, int>{};
      if (catCount == 0) {
        final primaryCategories = [
          ('outerwear', 'Outerwear', 'معاطف', 1),
          ('tops', 'Tops', 'علوي', 2),
          ('bottoms', 'Bottoms', 'سفلي', 3),
          ('dresses', 'Dresses', 'فساتين', 4),
          ('shoes', 'Shoes', 'أحذية', 5),
          ('bags', 'Bags', 'حقائب', 6),
          ('accessories', 'Accs', 'إكسسوار', 7),
        ];
        for (final (slug, en, ar, order) in primaryCategories) {
          final id = await txn.insert(DbSchema.clothingCategories, {
            'slug': slug,
            'name_en': en,
            'name_ar': ar,
            'parent_id': null,
            'sort_order': order,
          });
          categoryIds[slug] = id;
        }

        final subcategories = [
          ('utility_jacket', 'Utility Jacket', 'جاكيت عملي', 'outerwear', 10),
          ('tailored_blazer', 'Tailored Blazer', 'بليزر مفصل', 'outerwear', 11),
          ('cotton_tee', 'Cotton Tee', 'تيشيرت قطني', 'tops', 20),
          ('silk_blouse', 'Silk Blouse', 'بلوزة حرير', 'tops', 21),
          ('pleated_trousers', 'Pleated Trousers', 'بنطال بكسرات', 'bottoms', 30),
          ('leather_handbag', 'Leather Handbag', 'حقيبة جلدية', 'bags', 60),
        ];
        for (final (slug, en, ar, parentSlug, order) in subcategories) {
          final id = await txn.insert(DbSchema.clothingCategories, {
            'slug': slug,
            'name_en': en,
            'name_ar': ar,
            'parent_id': categoryIds[parentSlug],
            'sort_order': order,
          });
          categoryIds[slug] = id;
        }
      }

      // 4. Starter wardrobe items
      final itemCount = Sqflite.firstIntValue(
            await txn.rawQuery('SELECT COUNT(*) FROM ${DbSchema.clothingItems}'),
          ) ??
          0;
      final itemIds = <String, int>{};
      if (itemCount == 0) {
        final starterItems = [
          {
            'uuid': 'seed-item-olive-jacket',
            'user_id': userId,
            'category_id': categoryIds['outerwear']!,
            'subcategory_id': categoryIds['utility_jacket'],
            'name': 'Olive Utility Jacket',
            'name_ar': 'جاكيت عملي زيتي',
            'item_type': 'Utility Jacket',
            'color_name': 'Olive Green',
            'color_name_ar': 'أخضر زيتي',
            'color_hex': '#6B6248',
            'secondary_color': 'Warm Khaki',
            'brand': 'Atelier Collection',
            'size': 'M',
            'material': 'Cotton Twill',
            'material_ar': 'قطن تويل',
            'pattern': 'Solid',
            'season': 'Autumn / Winter',
            'style': 'Minimal Classic',
            'occasion': 'Everyday',
            'edition': 'ATELIER ARCHIVE',
            'care_notes':
                'Machine wash cold, hang dry. Pairs effortlessly with ivory cotton tees and straight-leg denim.',
            'image_path': 'assets/images/wardrobe_coat.jpg',
            'is_asset_image': 1,
            'wear_count': 14,
            'is_curated': 1,
            'is_favorite': 0,
            'created_at': now,
            'updated_at': now,
          },
          {
            'uuid': 'seed-item-ivory-tee',
            'user_id': userId,
            'category_id': categoryIds['tops']!,
            'subcategory_id': categoryIds['cotton_tee'],
            'name': 'Ivory Cotton Tee',
            'name_ar': 'تيشيرت قطني عاجي',
            'item_type': 'Cotton Tee',
            'color_name': 'Ivory White',
            'color_name_ar': 'أبيض عاجي',
            'color_hex': '#F7F4EB',
            'secondary_color': 'Cream',
            'brand': 'Totême',
            'size': 'S',
            'material': 'Organic Cotton',
            'material_ar': 'قطن عضوي',
            'pattern': 'Solid Knit',
            'season': 'All-Season',
            'style': 'Minimal Classic',
            'occasion': 'Weekend Casual',
            'edition': 'ESSENTIALS',
            'care_notes': 'Gentle wash at 30°C. Reshape while damp.',
            'image_path': 'assets/images/wardrobe_blouse.jpg',
            'is_asset_image': 1,
            'wear_count': 6,
            'is_curated': 1,
            'is_favorite': 0,
            'created_at': now,
            'updated_at': now,
          },
          {
            'uuid': 'seed-item-navy-blazer',
            'user_id': userId,
            'category_id': categoryIds['outerwear']!,
            'subcategory_id': categoryIds['tailored_blazer'],
            'name': 'Navy Tailored Blazer',
            'name_ar': 'بليزر كحلي مفصل',
            'item_type': 'Tailored Blazer',
            'color_name': 'Navy Blue',
            'color_name_ar': 'أزرق كحلي',
            'color_hex': '#232A3A',
            'secondary_color': 'Midnight',
            'brand': 'Max Mara',
            'size': 'M',
            'material': 'Structured Fit',
            'material_ar': 'قصة محددة',
            'pattern': 'Solid',
            'season': 'Autumn / Spring',
            'style': 'Parisian Chic',
            'occasion': 'Work & Executive',
            'edition': 'STUDIO LINE',
            'care_notes': 'Dry clean only. Steam lightly between wears.',
            'image_path': 'assets/images/wardrobe_pants.jpg',
            'is_asset_image': 1,
            'wear_count': 5,
            'is_curated': 0,
            'is_favorite': 0,
            'created_at': now,
            'updated_at': now,
          },
          {
            'uuid': 'seed-item-cherry-bag',
            'user_id': userId,
            'category_id': categoryIds['bags']!,
            'subcategory_id': categoryIds['leather_handbag'],
            'name': 'Cherry Red Handbag',
            'name_ar': 'حقيبة يد كرزية',
            'item_type': 'Handbag',
            'color_name': 'Cherry Red',
            'color_name_ar': 'أحمر كرزي',
            'color_hex': '#7A3040',
            'secondary_color': 'Burgundy',
            'brand': 'Bottega',
            'size': 'One Size',
            'material': 'Smooth Leather',
            'material_ar': 'جلد ناعم',
            'pattern': 'Solid',
            'season': 'All-Season',
            'style': 'Elegant',
            'occasion': 'Dinner Gala',
            'edition': 'ATELIER ARCHIVE',
            'care_notes': 'Store in dust bag away from direct sunlight.',
            'image_path': 'assets/images/wardrobe_bag.jpg',
            'is_asset_image': 1,
            'wear_count': 8,
            'is_curated': 1,
            'is_favorite': 0,
            'created_at': now,
            'updated_at': now,
          },
        ];

        for (final row in starterItems) {
          final id = await txn.insert(DbSchema.clothingItems, row);
          itemIds[row['uuid']! as String] = id;
        }
      }

      // 5. Starter outfits (Today's Pick & Curated Looks)
      final outfitCount = Sqflite.firstIntValue(
            await txn.rawQuery('SELECT COUNT(*) FROM ${DbSchema.outfits}'),
          ) ??
          0;
      if (outfitCount == 0) {
        final pickId = await txn.insert(DbSchema.outfits, {
          'uuid': 'seed-outfit-todays-pick',
          'user_id': userId,
          'title': 'The Cream Crochet Poncho Look',
          'title_ar': 'إطلالة البونشو الكريمي المحبوك',
          'subtitle': 'Executive & Gallery Lunch',
          'subtitle_ar': 'غداء عمل وزيارة معرض',
          'occasion': 'Executive & Gallery Lunch',
          'season': 'Autumn',
          'style_tag': 'Minimal Classic',
          'palette_json': jsonEncode(['Ivory', 'Cream', 'Sand']),
          'match_pct': 98,
          'cover_image_path': 'assets/images/splash_cashmere.jpg',
          'is_cover_asset': 1,
          'is_saved': 0,
          'is_todays_pick': 1,
          'scheduled_date': null,
          'notes':
              'Mild 18°C forecast makes today perfect for layering without bulk.',
          'created_at': now,
          'updated_at': now,
        });

        await txn.insert(DbSchema.outfits, {
          'uuid': 'seed-outfit-street-utility',
          'user_id': userId,
          'title': 'Olive Field Jacket & Denim',
          'title_ar': 'جاكيت زيتي وبنطال دنيم',
          'subtitle': 'Cotton twill, ribbed beanie, grey denim',
          'subtitle_ar': 'قطن تويل، قبعة محبوكة، دنيم رمادي',
          'occasion': 'Casual Outing',
          'season': 'Autumn / Winter',
          'style_tag': 'STREET UTILITY',
          'palette_json': jsonEncode(['Olive', 'Charcoal']),
          'match_pct': 97,
          'cover_image_path': 'assets/images/auth_curation.jpg',
          'is_cover_asset': 1,
          'is_saved': 0,
          'is_todays_pick': 0,
          'scheduled_date': null,
          'notes': '',
          'created_at': now,
          'updated_at': now,
        });

        await txn.insert(DbSchema.outfits, {
          'uuid': 'seed-outfit-bold-monochrome',
          'user_id': userId,
          'title': 'Marigold Fleece Tracksuit',
          'title_ar': 'طقم صوف ماريجولد',
          'subtitle': 'Sunshine fleece, white ankle boots',
          'subtitle_ar': 'صوف مشرق وبوت أبيض قصير',
          'occasion': 'Weekend',
          'season': 'Autumn',
          'style_tag': 'BOLD MONOCHROME',
          'palette_json': jsonEncode(['Camel', 'Ivory']),
          'match_pct': 95,
          'cover_image_path': 'assets/images/guest_beige.jpg',
          'is_cover_asset': 1,
          'is_saved': 0,
          'is_todays_pick': 0,
          'scheduled_date': null,
          'notes': '',
          'created_at': now,
          'updated_at': now,
        });

        if (itemIds.containsKey('seed-item-olive-jacket') &&
            itemIds.containsKey('seed-item-ivory-tee')) {
          await txn.insert(DbSchema.outfitItems, {
            'outfit_id': pickId,
            'clothing_item_id': itemIds['seed-item-olive-jacket']!,
            'slot_label': 'OUTER',
            'sort_order': 1,
          });
          await txn.insert(DbSchema.outfitItems, {
            'outfit_id': pickId,
            'clothing_item_id': itemIds['seed-item-ivory-tee']!,
            'slot_label': 'TOP',
            'sort_order': 2,
          });
        }
      }

      // 6. Starter notifications
      final notifCount = Sqflite.firstIntValue(
            await txn.rawQuery('SELECT COUNT(*) FROM ${DbSchema.notifications}'),
          ) ??
          0;
      if (notifCount == 0) {
        final seedNotifs = [
          {
            'user_id': userId,
            'category': 'outfits',
            'tag': 'Curated Edit',
            'tag_ar': 'تنسيق مختار',
            'title': "Curated Look for Tonight's Dinner Gala",
            'title_ar': 'إطلالة مختارة لحفل عشاء الليلة',
            'body':
                'Based on your 8 PM calendar invite, StyliQ generated a refined evening pairing.',
            'body_ar':
                'بناءً على موعدك في الثامنة، أنشأ StyliQ تنسيقاً مسائياً أنيقاً.',
            'time_label': '10m ago',
            'time_label_ar': 'منذ ١٠ د',
            'is_read': 0,
            'created_at': now,
          },
          {
            'user_id': userId,
            'category': 'weather',
            'tag': 'Climate Sync',
            'tag_ar': 'مزامنة الطقس',
            'title': 'Sudden Rain in Paris: 14°C Forecasted',
            'title_ar': 'أمطار مفاجئة في باريس: ١٤°م',
            'body':
                "We swapped your suede loafers for water-resistant Chelsea boots in today's rotation.",
            'body_ar':
                'استبدلنا حذاء الشمواه ببوت تشيلسي مقاوم للماء في تنسيق اليوم.',
            'time_label': '2h ago',
            'time_label_ar': 'منذ ساعتين',
            'is_read': 0,
            'created_at': now,
          },
          {
            'user_id': userId,
            'category': 'outfits',
            'tag': 'Schedule Ready',
            'tag_ar': 'الجدول جاهز',
            'title': "Tomorrow's Schedule Ready",
            'title_ar': 'إطلالة الغد جاهزة',
            'body':
                'Executive Creative Meeting scheduled for 10:00 AM. 3 pieces pre-steamed.',
            'body_ar': 'اجتماع إبداعي في العاشرة. ٣ قطع جاهزة لإطلالتك.',
            'time_label': 'Yesterday',
            'time_label_ar': 'أمس',
            'is_read': 1,
            'created_at': now,
          },
          {
            'user_id': userId,
            'category': 'wardrobe',
            'tag': 'Digital Wardrobe',
            'tag_ar': 'الخزانة الرقمية',
            'title': '3 New Items Tagged Successfully',
            'title_ar': 'تم وسم ٣ قطع جديدة بنجاح',
            'body':
                'AI identified fabric compositions and auto-categorized your cashmere knits.',
            'body_ar':
                'تعرّف الذكاء على نوعية الأقمشة وصنّف قطع الكشمير تلقائياً.',
            'time_label': '2 days ago',
            'time_label_ar': 'منذ يومين',
            'is_read': 1,
            'created_at': now,
          },
        ];
        for (final row in seedNotifs) {
          await txn.insert(DbSchema.notifications, row);
        }
      }
    });
  }

  /// Copies the starter wardrobe, style profile, outfits and notifications of
  /// the seeded demo profile (row 1) to [userId]. Called when an account signs
  /// in for the first time, so every account owns its own copy of the sample
  /// content instead of reading row 1's data.
  Future<void> seedUserContent(int userId) async {
    await init();
    if (userId <= 1) return;

    final existing = Sqflite.firstIntValue(
          await db.rawQuery(
            'SELECT COUNT(*) FROM ${DbSchema.clothingItems} WHERE user_id = ?',
            [userId],
          ),
        ) ??
        0;
    if (existing > 0) return;

    final now = DateTime.now().toIso8601String();
    await db.transaction((txn) async {
      await _seedStyleProfileFor(txn, userId, now);

      // Starter items, copied so the new account owns real rows.
      final itemRows = await txn.query(
        DbSchema.clothingItems,
        where: 'user_id = ?',
        whereArgs: [1],
      );
      final itemIdMap = <int, int>{};
      for (final row in itemRows) {
        final copy = Map<String, Object?>.from(row)
          ..remove('id')
          ..['user_id'] = userId
          ..['uuid'] = '${row['uuid']}-u$userId'
          ..['is_favorite'] = 0
          ..['created_at'] = now
          ..['updated_at'] = now;
        itemIdMap[row['id'] as int] =
            await txn.insert(DbSchema.clothingItems, copy);
      }

      // Curated outfits plus their item links.
      final outfitRows = await txn.query(
        DbSchema.outfits,
        where: 'user_id = ?',
        whereArgs: [1],
      );
      for (final row in outfitRows) {
        final sourceId = row['id'] as int;
        final copy = Map<String, Object?>.from(row)
          ..remove('id')
          ..['user_id'] = userId
          ..['uuid'] = '${row['uuid']}-u$userId'
          ..['is_saved'] = 0
          ..['created_at'] = now
          ..['updated_at'] = now;
        final newOutfitId = await txn.insert(DbSchema.outfits, copy);

        final slots = await txn.query(
          DbSchema.outfitItems,
          where: 'outfit_id = ?',
          whereArgs: [sourceId],
        );
        for (final slot in slots) {
          final mappedItem = itemIdMap[slot['clothing_item_id'] as int];
          if (mappedItem == null) continue;
          await txn.insert(DbSchema.outfitItems, {
            'outfit_id': newOutfitId,
            'clothing_item_id': mappedItem,
            'slot_label': slot['slot_label'],
            'sort_order': slot['sort_order'],
          });
        }
      }

      // Starter notifications.
      final notifRows = await txn.query(
        DbSchema.notifications,
        where: 'user_id = ?',
        whereArgs: [1],
      );
      for (final row in notifRows) {
        final copy = Map<String, Object?>.from(row)
          ..remove('id')
          ..['user_id'] = userId
          ..['is_read'] = 0
          ..['created_at'] = now;
        await txn.insert(DbSchema.notifications, copy);
      }
    });
  }

  Future<void> _seedStyleProfileFor(
    Transaction txn,
    int userId,
    String now,
  ) async {
    final styleCount = Sqflite.firstIntValue(
          await txn.rawQuery(
            'SELECT COUNT(*) FROM ${DbSchema.styleProfile} WHERE user_id = ?',
            [userId],
          ),
        ) ??
        0;
    if (styleCount > 0) return;

    final templateRows = await txn.query(
      DbSchema.styleProfile,
      where: 'user_id = ?',
      whereArgs: [1],
      limit: 1,
    );
    if (templateRows.isEmpty) {
      await txn.insert(DbSchema.styleProfile, {
        'user_id': userId,
        'updated_at': now,
      });
      return;
    }

    final copy = Map<String, Object?>.from(templateRows.first)
      ..remove('id')
      ..['user_id'] = userId
      ..['style_onboarding_completed'] = 0
      ..['moodboard_image_paths_json'] = jsonEncode(<String>[])
      ..['updated_at'] = now;
    await txn.insert(DbSchema.styleProfile, copy);
  }

  /// Closes the database connection (mainly for tests).
  Future<void> close() async {
    final current = _db;
    _db = null;
    _initFuture = null;
    if (current != null && current.isOpen) {
      await current.close();
    }
  }
}
