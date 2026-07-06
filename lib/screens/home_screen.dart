
import 'package:blackhole_war_app/core/responsive_helper.dart';
import 'package:blackhole_war_app/routes/app_router.dart';
import 'package:blackhole_war_app/widgets/background_color.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Responsive.init(context);
    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          const BackgroundColor(),

          // Logo + botones en un solo flujo vertical
          Padding(
            padding: EdgeInsets.only(top: 300.h, bottom: 100.h),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                // Logotipo
                SizedBox(
                  width: 600.w,
                  child: Image.asset('assets/ui/logoWar.png'),
                ),

                SizedBox(height: 200.h),

                // Botones inferiores
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ElevatedButton(onPressed: () {
                      context.push(AppRoutes.game);
                    }, child: const Text("INICIAR")),
                    SizedBox(height: 20.h),
                    
                    
                    ElevatedButton(onPressed: () {
                      context.push(AppRoutes.instruction);
                    }, child: const Text("INSTRUCCIONES")),
                    SizedBox(height: 20.h),
                    
                    
                    ElevatedButton(onPressed: () {
                      context.push(AppRoutes.credit);
                    }, child: const Text("CRÉDITOS")),
                    
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}