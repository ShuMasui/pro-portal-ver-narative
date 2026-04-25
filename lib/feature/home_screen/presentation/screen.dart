import 'package:flutter/material.dart';

import './widgets/tile.dart';

class Screen extends StatelessWidget {
  const Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.transparent),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: ListView.builder(
          itemCount: 10 + 1,
          itemBuilder: (context, index) {
            return index < 10
                ? Tile(
                    title: 'Fav. Topic',
                    body: ['本文 $index', '本文 $index', '本文 $index', '本文 $index'],
                  )
                : SizedBox(height: 94);
          },
        ),
      ),
    );
  }
}
