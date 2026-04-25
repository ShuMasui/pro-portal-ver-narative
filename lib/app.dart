import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pro_portal_mobile/core/router/router.dart';

import 'package:firebase_auth/firebase_auth.dart';

import 'core/auth/auth.dart';

class App extends ConsumerWidget {
  const App({super.key});

  // 型安全性のためのビルド関数
  MaterialApp _build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      routerConfig: ref.watch(routerProvider),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Boldonse',
        scaffoldBackgroundColor: Colors.white,
      ),
    );
  }

  // 依存関係の注入を行う関数
  void di(WidgetRef ref) {}

  // Firebaseの初期化を行う関数
  void firebaseInit() {
    FirebaseAuth.instance.useAuthEmulator('127.0.01', 9099); // モックへの接続
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    di(ref); // 依存関係の注入を行う関数

    firebaseInit(); // Firebaseの初期化を行う関数

    return _build(context, ref);
  }
}
