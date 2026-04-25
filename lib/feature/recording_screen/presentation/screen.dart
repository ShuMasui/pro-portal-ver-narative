import 'package:flutter/material.dart';

class Screen extends StatelessWidget {
  const Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.transparent),
      child: const Center(
        child: Text('Recording Screen', style: TextStyle(fontSize: 50)),
      ),
    );
  }
}
