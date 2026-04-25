import 'package:go_router/go_router.dart';

abstract class ScreenInfo {
  String get defaultPath;
  StatefulShellBranch get branch;
}
