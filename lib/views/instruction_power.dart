import 'package:blackhole_war_app/core/responsive_helper.dart';
import 'package:blackhole_war_app/theme/app_theme.dart';
import 'package:blackhole_war_app/widgets/logotipo_juego.dart';
import 'package:flutter/material.dart';

class InstructionPower extends StatelessWidget {
  const InstructionPower({super.key});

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

              Text('POWER-UPS',
              style: AppTypography.heading(40.sp),
              ),
              SizedBox(
                height: 20,
              ),
              Text('Los enemigos sueltan mejoras al caer',
              style: AppTypography.heading(30.sp),
              ),
              Text('Escudos, disparo doble, misiles teledirigidos y más. Recógelos rápido antes de que floten fuera de pantalla.'),
              
            ],
          )
          )
        ),

        // Image.asset('assets/ui/ins1.png')
      ],
    );
  }
}