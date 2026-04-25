import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Background extends StatelessWidget {
  const Background({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: SvgPicture.asset(
        'assets/core/background.svg',
        fit: BoxFit.fitWidth,
        width: MediaQuery.of(context).size.width,
      ),
    );
  }
}
