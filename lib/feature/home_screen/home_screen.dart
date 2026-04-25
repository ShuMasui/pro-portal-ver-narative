import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:pro_portal_mobile/feature/home_screen/data/info.dart';
import 'package:pro_portal_mobile/feature/home_screen/presentation/screen.dart';

import 'package:pro_portal_mobile/core/abstract/screen_info.dart';

final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

class HomeScreen extends ScreenInfo {
  @override
  String get defaultPath => Info.defaultPath;
  @override
  StatefulShellBranch get branch => StatefulShellBranch(
    navigatorKey: _navigatorKey,
    routes: [
      GoRoute(
        path: Info.defaultPath,
        builder: (context, state) => const Screen(),
      ),
    ],
  );
}
