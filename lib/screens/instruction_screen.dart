import 'package:blackhole_war_app/views/instruction_combo.dart';
import 'package:blackhole_war_app/views/instruction_enemy.dart';
import 'package:blackhole_war_app/views/instruction_points.dart';
import 'package:blackhole_war_app/views/instruction_power.dart';
import 'package:blackhole_war_app/views/instruction_ship.dart';
import 'package:blackhole_war_app/widgets/background_pages.dart';
import 'package:flutter/material.dart';

class InstructionScreen extends StatefulWidget {
  const InstructionScreen({super.key});

  @override
  State<InstructionScreen> createState() => _InstructionScreenState();
}

class _InstructionScreenState extends State<InstructionScreen> {

  //variables

  int selectedIndex = 0;

  final views = [
    InstructionShip(),
    InstructionEnemy(),
    InstructionCombo(),
    InstructionPower(),
    InstructionPoints()
    ]; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      iconTheme: const IconThemeData(color: Colors.white), 
    ),
    extendBodyBehindAppBar: true,

      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          BackgroundPages(),

          Positioned.fill(
            child: Image.asset('assets/ui/fondoPantallas.png', 
            fit: BoxFit.cover,
            )
          ),
        
         views[selectedIndex],

         BottomNavigationBar(
          currentIndex: selectedIndex,
          type: BottomNavigationBarType.shifting,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white70,
          onTap: (value) {
            setState(() {
              selectedIndex = value;
            });
          },

          items: [ 
          BottomNavigationBarItem(
            icon: Icon(Icons.airlines_outlined),
            activeIcon: Icon(Icons.airlines_outlined),
            label: 'Tu nave',
            backgroundColor: const Color(0xFF7b2cbf)
             ),

          BottomNavigationBarItem(
            icon: Icon(Icons.adb_outlined),
            activeIcon: Icon(Icons.adb),
            label: 'Enemigos',
            backgroundColor: const Color(0xFF006d77)
             ),

          BottomNavigationBarItem(
            icon: Icon(Icons.ac_unit_outlined),
            activeIcon: Icon(Icons.ac_unit),
            label: 'Combos',
            backgroundColor: const Color(0xFF9cab4e)
             ),      

          BottomNavigationBarItem(
            icon: Icon(Icons.price_change_outlined),
            activeIcon: Icon(Icons.price_change),
            label: 'Premios',
            backgroundColor: const Color(0xFFbc4749)
             ),

          BottomNavigationBarItem(
            icon: Icon(Icons.plus_one_outlined),
            activeIcon: Icon(Icons.plus_one),
            label: 'Puntaje',
            backgroundColor: const Color(0xFFfb8500)
             ),   

        ]
        )

         
        ],
      )
    );
  }
}