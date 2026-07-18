import 'dart:async';
import 'package:blackhole_war_app/components/enemigo.dart';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class Bala extends PositionComponent
    with HasGameReference, CollisionCallbacks {
  static const double _velocidad = 900;
  static const double _radio = 8;
  static const int _dano = 10;

  Bala({required Vector2 position})
      : super(
          position: position,
          size: Vector2.all(_radio * 2),
          anchor: Anchor.center,
        );

  @override
  FutureOr<void> onLoad() async {
    super.onLoad();
    add(CircleHitbox(radius: _radio, anchor: Anchor.center));
  }

  @override
  void render(Canvas canvas) {
    final paint = Paint()..color = const Color(0xFF58D2D3);
    canvas.drawCircle(Offset(size.x / 2, size.y / 2), _radio, paint);
  }

  @override
  void update(double dt) {
    super.update(dt);
    position.y -= _velocidad * dt;

    if (position.y + _radio < 0) {
      removeFromParent();
    }
  }

  @override
  void onCollisionStart(
    Set<Vector2> intersectionPoints,
    PositionComponent other,
  ) {
    super.onCollisionStart(intersectionPoints, other);

    if (other is Enemigo) {
      other.recibirDano(_dano);
      removeFromParent();
    }
  }
}