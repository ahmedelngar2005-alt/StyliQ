import 'package:firebase_auth/firebase_auth.dart' as fb;

import '../../profile/data/profile_repository.dart';
import '../domain/auth_repository.dart';

/// Firebase-backed authentication.
///
/// Signs users in with Firebase Auth and mirrors the result into the local
/// [UserProfile] so the rest of the app keeps working offline.
class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository({
    fb.FirebaseAuth? auth,
    ProfileRepository? profileRepository,
  })  : _auth = auth ?? fb.FirebaseAuth.instance,
        _profileRepo = profileRepository ?? ProfileRepository();

  final fb.FirebaseAuth _auth;
  final ProfileRepository _profileRepo;

  @override
  Future<void> signIn({required String email, required String password}) async {
    final cred = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    await _syncProfile(cred.user);
  }

  @override
  Future<void> createAccount({
    required String name,
    required String email,
    required String password,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    final cleanName = name.trim();
    if (cleanName.isNotEmpty) {
      await cred.user?.updateDisplayName(cleanName);
    }
    await _syncProfile(cred.user, fallbackName: cleanName);
  }

  @override
  Future<void> sendPasswordReset({required String email}) async {
    await _auth.sendPasswordResetEmail(email: email.trim());
  }

  /// Firebase signs the user in as soon as the account is created, so this is
  /// a no-op that just refreshes the local profile. It stays here so the
  /// existing verification screen keeps working.
  @override
  Future<void> verifyEmailCode({required String code}) async {
    final user = _auth.currentUser;
    if (user != null) {
      await user.reload();
      await _syncProfile(_auth.currentUser);
      return;
    }
    final profile = await _profileRepo.getProfile();
    await _profileRepo.updateProfile(
      profile.copyWith(isAuthenticated: true, isGuest: false),
    );
  }

  @override
  Future<void> continueAsGuest() async {
    if (_auth.currentUser != null) {
      await _auth.signOut();
    }
    final profile = await _profileRepo.getProfile();
    await _profileRepo.updateProfile(
      profile.copyWith(isAuthenticated: false, isGuest: true),
    );
  }

  @override
  Future<void> signOut() async {
    await _auth.signOut();
    final profile = await _profileRepo.getProfile();
    await _profileRepo.updateProfile(
      profile.copyWith(isAuthenticated: false, isGuest: false),
    );
  }

  Future<void> _syncProfile(fb.User? user, {String? fallbackName}) async {
    final profile = await _profileRepo.getProfile();
    final email = (user?.email ?? '').trim();
    final name = (user?.displayName ?? fallbackName ?? '').trim();
    final handle = name.isEmpty
        ? profile.handle
        : '@${name.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '')}';

    await _profileRepo.updateProfile(
      profile.copyWith(
        name: name.isEmpty ? profile.name : name,
        handle: handle,
        email: email.isEmpty ? profile.email : email,
        isAuthenticated: true,
        isGuest: false,
      ),
    );
  }
}
