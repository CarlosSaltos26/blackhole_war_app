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
                  child: Image.asset('assets/ui/ins2.png'),
                ),
        
                const SizedBox(height: 30),
        
                Text(
                  'ENEMIGOS',
                  style: AppTypography.heading(50.sp),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                
                Text(
                  '16+ oleadas, cada una más letal',
                  style: AppTypography.heading(40.sp, color: AppColors.accent), 
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(
                  'Cada oleada trae nuevos patrones de ataque y formaciones. Aprende su comportamiento o serás historia.',
                  style: AppTypography.body(26.sp, color: AppColors.textSecondary), 
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 30),
                
                Text(
                  'Jefes al final de cada tanda',
                  style: AppTypography.heading(40.sp, color: AppColors.accent),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(
                  'Cada cierto número de oleadas te espera un Boss con más vida, ataques especiales y su propia música de tensión.',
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