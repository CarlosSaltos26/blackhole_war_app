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
        const LogotipoJuego(),
        
        const Divider(
          color: Colors.white, 
          height: 40, 
          thickness: 1, 
          indent: 50, 
          endIndent: 50, 
        ),
        
        Container(
          width: 1000.w,
          margin: const EdgeInsets.symmetric(horizontal: 20), 
          decoration: BoxDecoration(
            color: const Color.fromARGB(40, 255, 255, 255),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Padding(
            padding: const EdgeInsets.all(25), 
            child: Column(
              mainAxisSize: MainAxisSize.min, 
              children: [
                SizedBox(
                  width: 200.w,
                  child: Image.asset('assets/ui/ins5.png'),
                ),
        
                const SizedBox(height: 30),
        
                Text(
                  'PUNTAJE Y VIDAS',
                  style: AppTypography.heading(50.sp),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                
                Text(
                  'Cada enemigo tiene su valor',
                  style: AppTypography.heading(40.sp, color: AppColors.accent), 
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(
                  'Los enemigos básicos dan pocos puntos; los más resistentes y los jefes, muchos más. El multiplicador de combo se aplica sobre cada punto.',
                  style: AppTypography.body(26.sp, color: AppColors.textSecondary), 
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 30),
                
                Text(
                  'Vidas limitadas',
                  style: AppTypography.heading(40.sp, color: AppColors.accent),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(
                  'Empiezas con un número fijo de vidas. Si las pierdes todas, termina la partida — pero tu puntaje más alto queda registrado.',
                  style: AppTypography.body(26.sp, color: AppColors.textSecondary), 
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 80), 
      ],
    );
  }
}