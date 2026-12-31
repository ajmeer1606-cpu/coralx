import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;

/// Firebase options for the CoralX project (ID: `coralx-lakshadweep`).
///
/// This file is intentionally a *placeholder*. After creating the Firebase
/// project and registering the CoralX apps (Android package `com.coralx.app`),
/// run:
///
///   dart pub global activate flutterfire_cli
///   flutterfire configure --project=coralx-lakshadweep
///
/// FlutterFire will overwrite this file with real platform options and write
/// `android/app/google-services.json` / `ios/Runner/GoogleService-Info.plist`.
/// Until then [firebaseConfigured] is false and the app runs in local demo
/// mode (mock catalogue, guest cart, local orders) — no credentials are
/// invented or hard-coded here.
abstract final class DefaultFirebaseOptions {
  static const bool firebaseConfigured = false;

  static FirebaseOptions get currentPlatform {
    throw UnsupportedError(
      'Firebase is not configured for CoralX yet. '
      'Run `flutterfire configure --project=coralx-lakshadweep` and rebuild.',
    );
  }
}
