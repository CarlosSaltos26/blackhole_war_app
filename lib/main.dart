
import 'package:blackhole_war_app/core/responsive_helper.dart';
import 'package:blackhole_war_app/routes/app_router.dart';
import 'package:blackhole_war_app/theme/app_theme.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    
    Responsive.init(context);
    
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      // home: HomeScreen(),
      routerConfig: appRouter,
      theme: appTheme,
    );
  }
}
