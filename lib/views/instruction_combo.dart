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
                  child: Image.asset('assets/ui/ins3.png'),
                ),
        
                const SizedBox(height: 30),
        
                Text(
                  'COMBOS Y FEVER MODE',
                  style: AppTypography.heading(50.sp),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                
                Text(
                  'No dejes de disparar',
                  style: AppTypography.heading(40.sp, color: AppColors.accent), 
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(
                  'Cada enemigo derribado sin fallar aumenta tu multiplicador de combo. Perder una vida o fallar reinicia el contador.',
                  style: AppTypography.body(26.sp, color: AppColors.textSecondary), 
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 30),
                
                Text(
                  'Entra en Fever Mode',
                  style: AppTypography.heading(40.sp, color: AppColors.accent),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(
                  'Al llegar a cierto combo, tu nave se sobrecarga: disparo más rápido, más puntos y una oleada de adrenalina — mientras dure.',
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