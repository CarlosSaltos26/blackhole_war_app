import 'package:blackhole_war_app/core/responsive_helper.dart';
import 'package:blackhole_war_app/theme/app_theme.dart';
import 'package:blackhole_war_app/widgets/logotipo_juego.dart';
import 'package:flutter/material.dart';

class InstructionEnemy extends StatelessWidget {
  const InstructionEnemy({super.key});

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
                child: Image.asset('assets/ui/ins2.png'),
              ),

              SizedBox(
                height: 40,
              ),

              Text('ENEMIGOS',
              style: AppTypography.heading(40.sp),
              ),
              SizedBox(
                height: 20,
              ),
              Text('16+ oleadas, cada una más letal',
              style: AppTypography.heading(30.sp),
              ),
              Text('Cada oleada trae nuevos patrones de ataque y formaciones. Aprende su comportamiento o serás historia.'),
              SizedBox(
                height: 20,
              ),
              Text('Jefes al final de cada tanda',
              style: AppTypography.heading(30.sp),
              ),
              Text('Cada cierto número de oleadas te espera un Boss con más vida, ataques especiales y su propia música de tensión.'),
              
            ],
          )
          )
        ),

        // Image.asset('assets/ui/ins1.png')
      ],
    );
  }
}