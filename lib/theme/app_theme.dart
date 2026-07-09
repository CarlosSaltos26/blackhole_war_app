import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color background = Color(0xFF0B1821); // azul marino base
  static const Color backgroundLight = Color(0xFF16222D); // paneles/cards
  static const Color surface = Color(0xFF1A2A36); // superficies elevadas (HUD, pausa)

  // Acento principal (bordes, íconos, títulos)
  static const Color accent = Color(0xFF58D2D3); // cian/turquesa del mockup
  static const Color accentDim = Color(0xFF2E7A7B); // versión atenuada (bordes inactivos)

  // Texto
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB8C4CC);

  // Estados / feedback de juego
  static const Color success = Color(0xFF4CD964); // vidas, power-ups positivos
  static const Color warning = Color(0xFFFFC107); // estrellas, combo
  static const Color danger = Color(0xFFFF4757); // daño, game over

  // Overlays
  static const Color overlayDark = Color(0xCC0B1821); // fondo semitransparente pausa/instrucciones
  static const Color cardBorder = accent;

}

class AppTypography {
  AppTypography._();

  static const String fontFamily = 'PixelFont'; // 

  static TextStyle heading(double size, {Color color = AppColors.accent}) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: FontWeight.bold,
      color: color,
      letterSpacing: 1.2,
    );
  }

  static TextStyle body(double size, {Color color = AppColors.textPrimary}) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: FontWeight.normal,
      color: color,
      height: 1.4,
    );
  }

  static TextStyle caption(double size, {Color color = AppColors.textSecondary}) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: FontWeight.normal,
      color: color,
    );
  }

  static TextStyle button(double size, {Color color = AppColors.textPrimary}) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: FontWeight.bold,
      color: color,
      letterSpacing: 0.8,
    );
  }
}


class AppDimens {
  AppDimens._();

  static const double cardRadius = 12.0;
  static const double buttonRadius = 8.0;
  static const double borderWidth = 2.0;
  static const double cardPadding = 16.0;
  static const double sectionSpacing = 24.0;
}


final ThemeData appTheme = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: AppColors.background,
  fontFamily: AppTypography.fontFamily,
  colorScheme: const ColorScheme.dark(
    primary: AppColors.accent,
    secondary: AppColors.warning,
    surface: AppColors.surface,
    error: AppColors.danger,
  ),
  textTheme: const TextTheme(
    bodyMedium: TextStyle(color: AppColors.textPrimary),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.accent,
      foregroundColor: AppColors.background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimens.buttonRadius),
      ),
    ),
  ),
);