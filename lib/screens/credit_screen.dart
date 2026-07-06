import 'package:blackhole_war_app/widgets/background_pages.dart';
import 'package:flutter/material.dart';

class CreditScreen extends StatelessWidget {
  const CreditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Stack(
          children: [
            //fondo oscuro para que no se vea el blanco
            BackgroundPages(),

            //imagen de fondo
            Positioned.fill(
              child: Image.asset('assets/ui/fondoPantallas.png',
              fit: BoxFit.cover,
              )),

              // Aqui va todo el contenido
          ],
        )
      ),
    );
  }
}