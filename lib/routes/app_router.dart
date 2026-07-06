import 'package:blackhole_war_app/screens/credit_screen.dart';
import 'package:blackhole_war_app/screens/game_screen.dart';
import 'package:blackhole_war_app/screens/home_screen.dart';
import 'package:blackhole_war_app/screens/instruction_screen.dart';
import 'package:go_router/go_router.dart';

class AppRoutes{
  static const String home = "/home_screen";
  static const String game = "/game_screen";
  static const String instruction = "/instructions_screen";
  static const String credit = "/credit_screen";
}

// GoRouter configuration
final appRouter = GoRouter(
  initialLocation: AppRoutes.home,
  routes: [
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) => HomeScreen(),
    ),

    GoRoute(
      path: AppRoutes.game,
      builder: (context, state) => GameScreen(),
    ),

    GoRoute(
      path: AppRoutes.instruction,
      builder: (context, state) => InstructionScreen(),
    ),

    GoRoute(
      path: AppRoutes.credit,
      builder: (context, state) => CreditScreen(),
    ),
  ],
);