import 'package:blackhole_war_app/core/responsive_helper.dart';
import 'package:blackhole_war_app/theme/app_theme.dart';
import 'package:blackhole_war_app/widgets/logotipo_juego.dart';
import 'package:flutter/material.dart';

class InstructionCombo extends StatelessWidget {
  const InstructionCombo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        LogotipoJuego(),

        Divider(
          color: Colors.white, 
          height: 60, 
          thickness: 1, 
          indent: 50, 
          endIndent: 50, 
        ),

        Container(
          width: 1000.w,
          height: 1000.h,
          decoration: BoxDecoration(
            color: Color.fromARGB(40, 255, 255, 255),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Padding(padding:EdgeInsetsGeometry.all(25),
          child: Column(
            children: [
              SizedBox(
                width: 200.w,
                child: Image.asset('assets/ui/ins3.png'),
              ),

              SizedBox(
                height: 40,
              ),

              Text('COMBOS Y FEVER MODES',
              style: AppTypography.heading(40.sp),
              ),
              SizedBox(
                height: 20,
              ),
              Text('No dejes de disparar',
              style: AppTypography.heading(30.sp),
              ),
              Text('Cada enemigo derribado sin fallar aumenta tu multiplicador de combo. Perder una vida o fallar reinicia el contador.'),
              SizedBox(
                height: 20,
              ),
              Text('Entra en Fever Mode',
              style: AppTypography.heading(30.sp),
              ),
              Text('Al llegar a cierto combo, tu nave se sobrecarga: disparo más rápido, más puntos y una oleada de adrenalina — mientras dure.'),
              
            ],
          )
          )
        ),

        // Image.asset('assets/ui/ins1.png')
      ],
    );
  }
}