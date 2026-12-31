import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'core/firebase_bootstrap.dart';
import 'state/shop_state.dart';

/// CoralX — One Ocean. Ten Islands. One Marketplace.
///
/// Firebase (project `coralx-lakshadweep`) is initialised when configured;
/// until then the app runs in local demo mode. See
/// `lib/core/firebase_options.dart` and the app README.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseBootstrap.init();
  runApp(
    ChangeNotifierProvider(
      create: (_) => ShopState(),
      child: const CoralXApp(),
    ),
  );
}
