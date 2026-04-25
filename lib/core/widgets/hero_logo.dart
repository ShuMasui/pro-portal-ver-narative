import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class HeroLogo extends StatelessWidget {
  const HeroLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final heroImg = SvgPicture.asset(
      'assets/core/herologo.svg',
      width: 120,
      height: 39,
    );

    final heroLogo = Container(
      width: 219,
      height: 54,
      decoration: BoxDecoration(
        color: Color(0xffd9d9d9),
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withAlpha(50),
            blurRadius: 8,
            offset: Offset(4, 4),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(horizontal: 49.5, vertical: 7.5),
      child: heroImg,
    );

    return heroLogo;
  }
}
