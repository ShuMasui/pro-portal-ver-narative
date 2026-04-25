import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pro_portal_mobile/core/widgets/background.dart';

import 'package:pro_portal_mobile/core/widgets/hero_logo.dart';

class BtmNavBar extends ConsumerWidget {
  const BtmNavBar({super.key, required StatefulNavigationShell navigationShell})
    : _navigationShell = navigationShell;

  final StatefulNavigationShell _navigationShell;

  BoxDecoration get _barDecoration => BoxDecoration(
    color: Colors.white,
    boxShadow: [
      BoxShadow(
        color: Colors.black12.withAlpha(50),
        blurRadius: 8,
        offset: Offset(0, -1),
      ),
    ],
    borderRadius: BorderRadius.only(
      topLeft: Radius.circular(30),
      topRight: Radius.circular(30),
    ),
  );

  BoxDecoration get _actionBtnDecoration => BoxDecoration(
    color: Colors.white,
    shape: BoxShape.circle,
    boxShadow: [
      BoxShadow(
        color: Colors.black12.withAlpha(50),
        blurRadius: 8,
        offset: Offset(0, 4),
      ),
    ],
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SingleChildScrollView(
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          decoration: BoxDecoration(color: Colors.white),
          child: Stack(
            children: [
              Positioned(right: 0, child: Background()),
              Column(
                children: [
                  SizedBox(height: 50),
                  Align(alignment: Alignment.topLeft, child: HeroLogo()),
                  SizedBox(height: 10),
                  Expanded(child: _navigationShell),
                  SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
                ],
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  height: 137,
                  child: Stack(
                    children: [
                      Positioned(
                        bottom: 0,
                        child: Container(
                          decoration: _barDecoration,
                          height: 92,
                          width: MediaQuery.of(context).size.width,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Expanded(
                                child: IconButton(
                                  onPressed: () => _navigationShell.goBranch(0),
                                  icon: Icon(Icons.home_rounded, size: 40),
                                ),
                              ),
                              Expanded(child: SizedBox(width: 55, height: 55)),
                              Expanded(
                                child: IconButton(
                                  onPressed: () => _navigationShell.goBranch(2),
                                  icon: const Icon(
                                    Icons.settings_rounded,
                                    size: 40,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 45,
                        left: MediaQuery.of(context).size.width / 2 - 45,
                        child: Container(
                          decoration: _actionBtnDecoration,
                          width: 90,
                          height: 90,
                          child: IconButton(
                            onPressed: () => _navigationShell.goBranch(1),
                            icon: const Icon(Icons.mic, size: 55),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
