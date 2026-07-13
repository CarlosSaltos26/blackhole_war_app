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
                  child: Image.asset('assets/ui/ins1.png'),
                ),
        
                const SizedBox(height: 30),
        
                Text(
                  'NAVE PRINCIPAL',
                  style: AppTypography.heading(50.sp),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                
                Text(
                  'Muévete inclinando tu dispositivo',
                  style: AppTypography.heading(40.sp, color: AppColors.accent), 
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(
                  'Inclina el teléfono a izquierda o derecha para esquivar el fuego enemigo. Tu nave responde al acelerómetro — mientras más rápido gires el equipo, más rápido se desliza por la pantalla.',
                  style: AppTypography.body(26.sp, color: AppColors.textSecondary), 
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 30),
                
                Text(
                  'Dispara sin soltar el mando',
                  style: AppTypography.heading(40.sp, color: AppColors.accent),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(
                  'El botón semi-transparente en pantalla dispara sin tapar tu visión. Mantén presionado para fuego continuo.',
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