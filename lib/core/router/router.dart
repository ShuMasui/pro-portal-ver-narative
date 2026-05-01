import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pro_portal_mobile/core/abstract/screen_info.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:pro_portal_mobile/core/auth/auth.dart';

import 'package:pro_portal_mobile/feature/btm_nav_bar/btm_nav_bar.dart';
import 'package:pro_portal_mobile/feature/home_screen/home_screen.dart';
import 'package:pro_portal_mobile/feature/setting_screen/setting_screen.dart';
import 'package:pro_portal_mobile/feature/recording_screen/recording_screen.dart';

import 'package:pro_portal_mobile/feature/sigin_screen/sign_screen.dart';

part 'router.g.dart';

// サインイン後の画面追加時にいじる
List<ScreenInfo> get _signedInScreens => [
  HomeScreen(),
  RecordingScreen(),
  SettingScreen(),
];

// サインイン後の画面追加時に追加する
List<ScreenInfo> get _signinScreens => [SignInScreen()];

// ==========================================================================
// 画面追加時にいじらない
// ==========================================================================
final List<StatefulShellBranch> _signedInBranches = _signedInScreens
    .map((e) => e.branch)
    .toList();

final List<StatefulShellBranch> _signInBranches = _signinScreens
    .map((e) => e.branch)
    .toList();

final List<String> _signedInPaths = _signedInScreens
    .map((e) => e.defaultPath)
    .toList();

final List<String> _signInPaths = _signinScreens
    .map((e) => e.defaultPath)
    .toList();

@riverpod
GoRouter router(Ref ref) {
  return ref.watch(signInStateProvider)
      ? GoRouter(
          initialLocation: HomeScreen().defaultPath,
          redirect: (context, state) => _signedInRedirect(context, state),
          routes: [
            StatefulShellRoute.indexedStack(
              branches: _signedInBranches,
              builder: (_, __, child) => BtmNavBar(navigationShell: child),
            ),
          ],
        )
      : GoRouter(
          initialLocation: SignInScreen().defaultPath,
          redirect: (context, state) => _signInRedirect(context, state),
          routes: [
            StatefulShellRoute.indexedStack(
              branches: _signInBranches,
              builder: (_, __, child) => child,
            ),
          ],
        );
}

String? _signedInRedirect(BuildContext context, GoRouterState state) {
  final location = state.uri.toString();

  if (!_signedInPaths.contains(location)) {
    return HomeScreen().defaultPath;
  } else {
    return null;
  }
}

String? _signInRedirect(BuildContext context, GoRouterState state) {
  final location = state.uri.toString();

  if (!_signInPaths.contains(location)) {
    return SignInScreen().defaultPath;
  } else {
    return null;
  }
}

@riverpod
bool signInState(Ref ref) {
  return ref
      .watch(authStreamProvider)
      .when(
        data: (user) => user != null,
        error: (error, stackTrace) => false,
        loading: () => false,
      );
}
