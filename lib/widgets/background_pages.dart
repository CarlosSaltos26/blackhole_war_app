import 'package:flutter/material.dart';

class BackgroundPages extends StatelessWidget {
  const BackgroundPages({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,

          colors: [Color(0xFF0b1821),Color(0xFF1b2f3d)],

          stops: [0.0, 0.85]
          
          )
      ),
    );
  }
}