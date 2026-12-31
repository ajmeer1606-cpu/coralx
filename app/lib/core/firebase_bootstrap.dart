import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

import 'firebase_options.dart';

/// Initialises Firebase when real options exist; otherwise the app starts in
/// local demo mode so the CoralX UI is fully usable before project setup.
abstract final class FirebaseBootstrap {
  static bool isReady = false;

  static Future<void> init() async {
    if (!DefaultFirebaseOptions.firebaseConfigured) {
      if (kDebugMode) {
        debugPrint(
          'CoralX: Firebase not configured — running in local demo mode. '
          'See lib/core/firebase_options.dart.',
        );
      }
      return;
    }
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    isReady = true;
  }
}
