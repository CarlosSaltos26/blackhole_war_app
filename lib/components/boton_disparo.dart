import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';


class BotonDisparo extends SpriteComponent
    with TapCallbacks, HasGameReference {
  final VoidCallback onFireStart;
  final VoidCallback? onFireEnd;
  final bool continuousFire;
  final double fireRate; 

  bool _isPressed = false;
  double _timeSinceLastShot = 0;

  BotonDisparo({
    required this.onFireStart,
    this.onFireEnd,
    this.continuousFire = true,
    this.fireRate = 5,
    super.position,
    double radius = 90,
  }) : super(size: Vector2.all(radius * 2), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    sprite = await game.loadSprite('boton.png');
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
  bool onTapDown(TapDownEvent event) {
    _isPressed = true;
    _timeSinceLastShot = 0;
    scale = Vector2.all(0.92); 
    onFireStart(); 
    return true;
  }

  @override
  bool onTapUp(TapUpEvent event) {
    _isPressed = false;
    scale = Vector2.all(1.0);
    onFireEnd?.call();
    return true;
  }

  @override
  void onTapCancel(TapCancelEvent event) {
    _isPressed = false;
    scale = Vector2.all(1.0);
    onFireEnd?.call();
  }

  
  @override
  bool containsLocalPoint(Vector2 point) {
    final center = size / 2;
    return point.distanceTo(center) <= size.x / 2;
  }
}