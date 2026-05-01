import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:pro_portal_mobile/firebase_options.dart';

import 'package:pro_portal_mobile/app.dart';

import 'core/auth/auth.dart';

/// アプリのエントリーポイント
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final scope = ProviderScope(
    overrides: [authProvider.overrideWithValue(AuthMock())],
    child: App(),
  );

  runApp(scope);
}
