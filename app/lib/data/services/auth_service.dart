import 'package:firebase_auth/firebase_auth.dart';

import '../../core/firebase_bootstrap.dart';
import '../models/app_user.dart';

/// CoralX authentication.
///
/// Uses Firebase Auth (email/password) once Firebase is configured for the
/// `coralx-lakshadweep` project. In demo mode it keeps a local profile so the
/// account and checkout flows can be exercised without a backend.
class AuthService {
  AuthService({FirebaseAuth? auth}) : _auth = auth;

  final FirebaseAuth? _auth;

  FirebaseAuth get _authInstance => _auth ?? FirebaseAuth.instance;

  AppUser? get currentUser {
    if (!FirebaseBootstrap.isReady) return null;
    final user = _authInstance.currentUser;
    if (user == null) return null;
    return AppUser(
      uid: user.uid,
      name: user.displayName ?? user.email?.split('@').first ?? 'CoralX Member',
      email: user.email ?? '',
    );
  }

  Future<AppUser> signIn(String email, String password) async {
    if (!FirebaseBootstrap.isReady) {
      return AppUser(
        uid: 'demo-${email.hashCode.abs()}',
        name: email.split('@').first,
        email: email,
      );
    }
    final cred = await _authInstance.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    final user = cred.user!;
    return AppUser(
      uid: user.uid,
      name: user.displayName ?? email.split('@').first,
      email: user.email ?? email.trim(),
    );
  }

  Future<AppUser> register(String name, String email, String password) async {
    if (!FirebaseBootstrap.isReady) {
      return AppUser(
        uid: 'demo-${email.hashCode.abs()}',
        name: name,
        email: email,
      );
    }
    final cred = await _authInstance.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    await cred.user?.updateDisplayName(name.trim());
    return AppUser(uid: cred.user!.uid, name: name.trim(), email: email.trim());
  }

  Future<void> signOut() async {
    if (FirebaseBootstrap.isReady) await _authInstance.signOut();
  }
}
