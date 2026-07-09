import 'package:blackhole_war_app/core/responsive_helper.dart';
import 'package:blackhole_war_app/theme/app_theme.dart';
import 'package:blackhole_war_app/widgets/logotipo_juego.dart';
import 'package:flutter/material.dart';

class InstructionPoints extends StatelessWidget {
  const InstructionPoints({super.key});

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

              Text('PUNTAJE Y VIDAS',
              style: AppTypography.heading(40.sp),
              ),
              SizedBox(
                height: 20,
              ),
              Text('Cada enemigo tiene su valor',
              style: AppTypography.heading(30.sp),
              ),
              Text('Los enemigos básicos dan pocos puntos; los más resistentes y los jefes, muchos más. El multiplicador de combo se aplica sobre cada punto.'),
              SizedBox(
                height: 20,
              ),
              Text('Vidas limitadas',
              style: AppTypography.heading(30.sp),
              ),
              Text('Empiezas con un número fijo de vidas. Si las pierdes todas, termina la partida — pero tu puntaje más alto queda registrado.'),
              
            ],
          )
          )
        ),

        // Image.asset('assets/ui/ins1.png')
      ],
    );
  }
}