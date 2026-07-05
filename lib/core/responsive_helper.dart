import 'package:flutter/material.dart';

/// Helper de diseño responsivo para las pantallas de FLUTTER puro
/// (menú, tienda, configuración, etc).
///
/// NO usar dentro de Flame: el juego ya maneja su propio escalado
/// con el FixedResolutionViewport de 1080x1920.
///
/// Uso:
/// 1. Llamar Responsive.init(context) una sola vez al inicio del build
///   de cada pantalla (ver ejemplo más abajo).
/// 2. Usar Responsive.w(x), Responsive.h(y), Responsive.sp(z)
///   o la sintaxis corta: 24.w, 100.h, 16.sp
class Responsive {
  Responsive._(); // evita instanciar la clase por error

  static const double baseWidth = 1080;
  static const double baseHeight = 1920;

  static Size _screenSize = Size.zero;
  static bool _initialized = false;

  /// Debe llamarse al principio del método build() de cada pantalla,
  /// antes de usar w(), h() o sp().
  static void init(BuildContext context) {
    _screenSize = MediaQuery.sizeOf(context);
    _initialized = true;
  }

  static void _checkInit() {
    assert(
      _initialized,
      'Responsive.init(context) no fue llamado. '
      'Llamalo al principio del build() de tu pantalla antes de usar w/h/sp.',
    );
  }

  static double get screenWidth => _screenSize.width;
  static double get screenHeight => _screenSize.height;

  /// Ancho proporcional respecto al diseño base (1080)
  static double w(double inputWidth) {
    _checkInit();
    return (inputWidth / baseWidth) * _screenSize.width;
  }

  /// Alto proporcional respecto al diseño base (1920)
  static double h(double inputHeight) {
    _checkInit();
    return (inputHeight / baseHeight) * _screenSize.height;
  }

  /// Tamaño de fuente proporcional (se basa en el ancho para que
  /// el texto no crezca de más en pantallas muy altas/angostas)
  static double sp(double inputFontSize) {
    _checkInit();
    return (inputFontSize / baseWidth) * _screenSize.width;
  }
}

/// Sintaxis corta: 24.w, 100.h, 16.sp
/// Requiere que Responsive.init(context) ya haya sido llamado
/// en el build actual.
extension ResponsiveDouble on num {
  double get w => Responsive.w(toDouble());
  double get h => Responsive.h(toDouble());
  double get sp => Responsive.sp(toDouble());
}
