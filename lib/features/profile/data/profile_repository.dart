import 'dart:typed_data';

import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../../../core/data/mock_profile.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/db_schema.dart';
import '../../../core/storage/local_image_storage.dart';
import '../models/style_profile.dart';
import '../models/user_profile.dart';

/// SQLite-backed repository for [UserProfile] and [StyleProfile].
class ProfileRepository {
  ProfileRepository({
    AppDatabase? database,
    LocalImageStorage? imageStorage,
  })  : _db = database ?? AppDatabase.instance,
        _images = imageStorage ?? LocalImageStorage.instance;

  final AppDatabase _db;
  final LocalImageStorage _images;

  Future<UserProfile> getProfile() async {
    await _db.init();
    final rows = await _db.db.query(
      DbSchema.userProfile,
      orderBy: 'id ASC',
      limit: 1,
    );
    if (rows.isEmpty) {
      final now = DateTime.now().toIso8601String();
      final defaultProfile = UserProfile(
        name: MockProfile.name,
        handle: MockProfile.handle,
        email: MockProfile.email,
        phone: MockProfile.phone,
        stylingBias: MockProfile.bias,
        city: MockProfile.city,
        createdAt: now,
        updatedAt: now,
      );
      final id = await _db.db.insert(
        DbSchema.userProfile,
        defaultProfile.toMap()..remove('id'),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      final created = defaultProfile.copyWith(id: id);
      _syncLegacyMock(created);
      return created;
    }
    final profile = UserProfile.fromMap(rows.first);
    _syncLegacyMock(profile);
    return profile;
  }

  Future<UserProfile> updateProfile(UserProfile profile) async {
    await _db.init();
    final now = DateTime.now().toIso8601String();
    final updated = profile.copyWith(updatedAt: now);
    await _db.db.update(
      DbSchema.userProfile,
      updated.toMap()..remove('id'),
      where: 'id = ?',
      whereArgs: [updated.id],
    );
    _syncLegacyMock(updated);
    return updated;
  }

  Future<UserProfile> updateAvatarBytes(
    UserProfile current,
    Uint8List bytes,
  ) async {
    final newPath = await _images.replaceWithBytes(
      oldPath: current.avatarPath,
      newBytes: bytes,
      bucket: ImageBucket.profile,
    );
    return updateProfile(current.copyWith(avatarPath: newPath));
  }

  Future<UserProfile> updateAvatarFile(
    UserProfile current,
    String sourceFilePath,
  ) async {
    final newPath = await _images.replaceWithFile(
      oldPath: current.avatarPath,
      newSourceFilePath: sourceFilePath,
      bucket: ImageBucket.profile,
    );
    return updateProfile(current.copyWith(avatarPath: newPath));
  }

  Future<UserProfile> removeAvatar(UserProfile current) async {
    await _images.deleteManagedImage(current.avatarPath);
    return updateProfile(current.copyWith(clearAvatarPath: true));
  }

  Future<StyleProfile> getStyleProfile({int userId = 1}) async {
    await _db.init();
    final rows = await _db.db.query(
      DbSchema.styleProfile,
      where: 'user_id = ?',
      whereArgs: [userId],
      limit: 1,
    );
    if (rows.isEmpty) {
      final now = DateTime.now().toIso8601String();
      final created = StyleProfile(userId: userId, updatedAt: now);
      final id = await _db.db.insert(
        DbSchema.styleProfile,
        created.toMap()..remove('id'),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      return created.copyWith(id: id);
    }
    return StyleProfile.fromMap(rows.first);
  }

  Future<StyleProfile> updateStyleProfile(StyleProfile styleProfile) async {
    await _db.init();
    final now = DateTime.now().toIso8601String();
    final updated = styleProfile.copyWith(updatedAt: now);
    final count = await _db.db.update(
      DbSchema.styleProfile,
      updated.toMap()..remove('id'),
      where: 'user_id = ?',
      whereArgs: [updated.userId],
    );
    if (count == 0) {
      final id = await _db.db.insert(
        DbSchema.styleProfile,
        updated.toMap()..remove('id'),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      return updated.copyWith(id: id);
    }
    return updated;
  }

  Future<StyleProfile> addMoodboardImageBytes(
    StyleProfile current,
    Uint8List bytes,
  ) async {
    final path = await _images.importBytes(bytes, bucket: ImageBucket.moodboard);
    final paths = [...current.moodboardImagePaths, path];
    return updateStyleProfile(current.copyWith(moodboardImagePaths: paths));
  }

  Future<StyleProfile> removeMoodboardImage(
    StyleProfile current,
    String path,
  ) async {
    await _images.deleteManagedImage(path);
    final paths = current.moodboardImagePaths
        .where((p) => p != path)
        .toList(growable: false);
    return updateStyleProfile(current.copyWith(moodboardImagePaths: paths));
  }

  Future<UserProfile> resetToDefaultAccount() async {
    await _db.init();
    final current = await getProfile();
    await _images.deleteManagedImage(current.avatarPath);
    final now = DateTime.now().toIso8601String();
    final reset = UserProfile(
      id: current.id,
      name: 'Alexandra Vance',
      handle: '@alexandravance',
      email: 'alexandra.vogue@atelier.com',
      phone: '+1 (555) 382-9014',
      stylingBias: 'Feminine',
      city: 'Paris, France',
      avatarPath: null,
      membershipTier: 'ATELIER SALON MEMBER',
      isGuest: false,
      isAuthenticated: false,
      createdAt: current.createdAt.isEmpty ? now : current.createdAt,
      updatedAt: now,
    );
    return updateProfile(reset);
  }

  void _syncLegacyMock(UserProfile profile) {
    MockProfile.name = profile.name;
    MockProfile.handle = profile.handle;
    MockProfile.email = profile.email;
    MockProfile.phone = profile.phone;
    MockProfile.bias = profile.stylingBias;
    MockProfile.city = profile.city;
  }
}
