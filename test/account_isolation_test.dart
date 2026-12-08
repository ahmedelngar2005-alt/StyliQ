import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:styliq/core/database/app_database.dart';
import 'package:styliq/core/session/user_session.dart';
import 'package:styliq/features/notifications/data/notifications_repository.dart';
import 'package:styliq/features/profile/data/profile_repository.dart';
import 'package:styliq/features/wardrobe/data/wardrobe_repository.dart';
import 'package:styliq/features/wardrobe/models/clothing_item.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  sqfliteFfiInit();

  test('two accounts keep separate wardrobes, styles and notifications',
      () async {
    final dir = Directory.systemTemp.createTempSync('styliq_iso_');
    final db = AppDatabase(
      databaseFactory: databaseFactoryFfiNoIsolate,
      overridePath: p.join(dir.path, 'iso.db'),
    );
    await db.init();

    final profiles = ProfileRepository(database: db);
    final wardrobe = WardrobeRepository(database: db);
    final notifications = NotificationsRepository(database: db);

    // Guest demo data stays on row 1.
    expect(UserSession.instance.localUserId, 1);
    expect((await wardrobe.getClothingItems()).length, 4);

    final a = await profiles.ensureProfileForFirebaseUser(
      uid: 'uid-a',
      name: 'Nada Hossam',
      email: 'nada@example.com',
    );
    expect(a.id, isNot(1));
    expect(UserSession.instance.localUserId, a.id);
    expect((await wardrobe.getClothingItems()).length, 4);

    await wardrobe.addClothingItem(
      const ClothingItem(
        uuid: '',
        categoryId: 0,
        categorySlug: 'tops',
        name: 'Nada Silk Blouse',
        itemType: 'Blouse',
        colorName: 'Ivory',
        imagePath: '',
      ),
    );
    expect((await wardrobe.getClothingItems()).length, 5);
    expect((await notifications.getNotifications()).length, 4);

    final b = await profiles.ensureProfileForFirebaseUser(
      uid: 'uid-b',
      name: 'Sara Test',
      email: 'sara@example.com',
    );
    expect(b.id, isNot(a.id));
    expect(UserSession.instance.localUserId, b.id);

    final bItems = await wardrobe.getClothingItems();
    expect(bItems.length, 4);
    expect(bItems.any((i) => i.name == 'Nada Silk Blouse'), isFalse);

    // Style onboarding + mood are per account.
    final styleA = await profiles.getStyleProfile(userId: a.id);
    expect(styleA.styleOnboardingCompleted, isFalse);
    await profiles.updateStyleProfile(styleA.copyWith(
      styleOnboardingCompleted: true,
      preferredStyles: const ['Streetwear', 'Formal'],
      mood: 'Bold',
    ));

    UserSession.instance.bind(localUserId: b.id, firebaseUid: 'uid-b');
    final styleB = await profiles.getStyleProfile();
    expect(styleB.styleOnboardingCompleted, isFalse);
    expect(styleB.preferredStyles.contains('Streetwear'), isFalse);
    expect(styleB.mood, 'Confident');

    UserSession.instance.bind(localUserId: a.id, firebaseUid: 'uid-a');
    final styleA2 = await profiles.getStyleProfile();
    expect(styleA2.styleOnboardingCompleted, isTrue);
    expect(styleA2.mood, 'Bold');
    expect(styleA2.preferredStyles, contains('Streetwear'));

    // Outfits and stats are per account as well.
    final aOutfits = await wardrobe.getOutfits();
    expect(aOutfits.length, 3);
    final aStats = await wardrobe.getStats();
    expect(aStats.totalItems, 5);
    UserSession.instance.bind(localUserId: b.id, firebaseUid: 'uid-b');
    expect((await wardrobe.getStats()).totalItems, 4);
    expect((await wardrobe.getOutfits()).length, 3);

    UserSession.instance.bind(localUserId: a.id, firebaseUid: 'uid-a');
    // Profile lookups follow the session too.
    expect((await profiles.getProfile()).name, 'Nada Hossam');
    UserSession.instance.bindGuest();
    expect((await profiles.getProfile()).name, 'Alexandra Vance');

    await db.close();
  });
}
