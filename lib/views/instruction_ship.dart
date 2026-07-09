import 'package:blackhole_war_app/core/responsive_helper.dart';
import 'package:blackhole_war_app/theme/app_theme.dart';
import 'package:blackhole_war_app/widgets/logotipo_juego.dart';
import 'package:flutter/material.dart';

class InstructionShip extends StatelessWidget {
  const InstructionShip({super.key});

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
                child: Image.asset('assets/ui/ins1.png'),
              ),

              SizedBox(
                height: 40,
              ),

              Text('NAVE PRINCIPAL',
              style: AppTypography.heading(40.sp),
              ),
              SizedBox(
                height: 20,
              ),
              Text('Muévete inclinando tu dispositivo',
              style: AppTypography.heading(30.sp),
              ),
              Text('Inclina el teléfono a izquierda o derecha para esquivar el fuego enemigo. Tu nave responde al acelerómetro — mientras más rápido gires el equipo, más rápido se desliza por la pantalla.'),
              SizedBox(
                height: 20,
              ),
              Text('Dispara sin soltar el mando',
              style: AppTypography.heading(30.sp),
              ),
              Text('El botón semi-transparente en pantalla dispara sin tapar tu visión. Mantén presionado para fuego continuo.'),
              
            ],
          )
          )
        ),

        // Image.asset('assets/ui/ins1.png')
      ],
    );
  }
}