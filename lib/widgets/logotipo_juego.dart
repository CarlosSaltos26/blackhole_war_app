import 'package:blackhole_war_app/core/responsive_helper.dart';
import 'package:flutter/material.dart';

class LogotipoJuego extends StatelessWidget {
  const LogotipoJuego({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.only(top: 50),
      child: SizedBox(
        width: 500.w,
        child: Image.asset('assets/ui/logoWar.png'),
      ),
    );
  }
}