import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';

/// Botón de disparo. Soporta disparo único al tocar y
/// disparo continuo mientras se mantiene presionado (auto-fire).
class BotonDisparo extends PositionComponent with TapCallbacks {
  final VoidCallback onFireStart;
  final VoidCallback? onFireEnd;
  final bool continuousFire;
  final double fireRate; // disparos por segundo (solo si continuousFire = true)

  bool _isPressed = false;
  double _timeSinceLastShot = 0;

  late final Paint _fillPaint;
  late final Paint _borderPaintNormal;
  late final Paint _borderPaintPressed;
  late final Paint _iconPaint;

  BotonDisparo({
    required this.onFireStart,
    this.onFireEnd,
    this.continuousFire = true,
    this.fireRate = 5,
    super.position,
    double radius = 90,
  }) : super(size: Vector2.all(radius * 2), anchor: Anchor.center) {
    _fillPaint = Paint()..color = const Color(0xFF0B1821).withOpacity(0.55);
    _borderPaintNormal = Paint()
      ..color = const Color(0xFF58D2D3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    _borderPaintPressed = Paint()
      ..color = const Color(0xFF58D2D3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6;
    _iconPaint = Paint()..color = const Color(0xFF58D2D3);
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (_isPressed && continuousFire) {
      _timeSinceLastShot += dt;
      final interval = 1 / fireRate;
      if (_timeSinceLastShot >= interval) {
        _timeSinceLastShot = 0;
        onFireStart();
      }
    }
  }

  @override
  void render(Canvas canvas) {
    final center = (size / 2).toOffset();
    final radius = size.x / 2;

    canvas.drawCircle(center, radius, _fillPaint);
    canvas.drawCircle(
      center,
      radius - 2,
      _isPressed ? _borderPaintPressed : _borderPaintNormal,
    );

    // Ícono simple tipo "play/disparo" — reemplázalo por un sprite cuando tengas el asset
    final path = Path()
      ..moveTo(center.dx - radius * 0.25, center.dy - radius * 0.35)
      ..lineTo(center.dx - radius * 0.25, center.dy + radius * 0.35)
      ..lineTo(center.dx + radius * 0.35, center.dy)
      ..close();
    canvas.drawPath(path, _iconPaint);
  }

  @override
  bool onTapDown(TapDownEvent event) {
    _isPressed = true;
    _timeSinceLastShot = 0;
    onFireStart(); // disparo inmediato al tocar, aunque no sea continuo
    return true;
  }

  @override
  bool onTapUp(TapUpEvent event) {
    _isPressed = false;
    onFireEnd?.call();
    return true;
  }

  @override
  void onTapCancel(TapCancelEvent event) {
    _isPressed = false;
    onFireEnd?.call();
  }

  // Hitbox circular en vez del rectángulo por defecto, para que
  // el toque solo se registre dentro del círculo visible.
  @override
  bool containsLocalPoint(Vector2 point) {
    final center = size / 2;
    return point.distanceTo(center) <= size.x / 2;
  }
}