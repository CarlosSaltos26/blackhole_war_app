import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class BackgroundItem extends PositionComponent {
  BackgroundItem()
      : super(
          size: Vector2(1080, 1920),
          position: Vector2.zero(),
        );

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    final rect = Rect.fromLTWH(0, 0, size.x, size.y);

    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: const [
          Color(0xFF0B1821),
          Color(0xFF1B2F3D),
        ],
        stops: const [0.7, 0.99],
      ).createShader(rect);

    canvas.drawRect(rect, paint);
  }
}