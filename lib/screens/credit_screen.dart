import 'package:blackhole_war_app/core/responsive_helper.dart';
import 'package:blackhole_war_app/widgets/background_pages.dart';
import 'package:flutter/material.dart';

class CreditScreen extends StatelessWidget {
  const CreditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Si usas tu Responsive helper, puedes usar las extensiones .w o .h 
    // Para este ejemplo usaremos espaciados estándar adaptables.

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // 1. Fondo oscuro base
          const BackgroundPages(),

          // 2. Imagen de fondo estirada
          Positioned.fill(
            child: Image.asset(
              'assets/ui/fondoPantallas.png',
              fit: BoxFit.cover,
            ),
          ),

          // 3. Contenido principal con Scroll para evitar overflows
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 20),
                    
                    // TÍTULO DE LA PANTALLA
                     Text(
                      "CRÉDITOS",
                      style: TextStyle(
                        fontFamily: 'PixelifySans', 
                        fontSize: 80.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.orange, 
                        letterSpacing: 2,
                      ),
                    ),
                    
                    const SizedBox(height: 40),
                    
                    // SECCIÓN: DESARROLLO
                    _buildCreditSection(
                      title: "DESARROLLO Y LOGÍSTICA",
                      names: ["Graphic Lab"],
                    ),
                    
                    // SECCIÓN: ARTE
                    _buildCreditSection(
                      title: "DISEÑO DE NAVES Y ARTE",
                      names: ["Carlos Javier Saltos Falconí"],
                    ),
                    
                    // SECCIÓN: TECNOLOGÍA
                    _buildCreditSection(
                      title: "TECNOLOGÍA",
                      names: ["Flutter Framework", "Flame Engine"],
                    ),
                    
                    const SizedBox(height: 30),
                    
                    // AGRADECIMIENTOS
                    Text(
                      "AGRADECIMIENTOS ESPECIALES",
                      style: TextStyle(
                        fontFamily: 'PixelifySans',
                        fontSize: 34.sp,
                        color: Colors.lightBlueAccent,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "A todos los pilotos galácticos que defienden el universo de los agujeros negros. ¡Gracias por jugar!",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30.sp,
                        color: Colors.white70,
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "https://www.flaticon.es/",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30.sp,
                        color: Colors.white70,
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 2),

                    Text(
                      "https://www.freepik.es/",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30.sp,
                        color: Colors.white70,
                        height: 1.5,
                      ),
                    ),
                    
                    const SizedBox(height: 40),
                    
                    // VERSIÓN DEL JUEGO
                    const Text(
                      "v1.0.0 - 2026",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white38,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  
  Widget _buildCreditSection({required String title, required List<String> names}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 30.0),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'PixelifySans',
              fontSize: 16,
              color: Colors.orangeAccent,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 8),
          ...names.map((name) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 2.0),
                child: Text(
                  name,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              )),
        ],
      ),
    );
  }
}