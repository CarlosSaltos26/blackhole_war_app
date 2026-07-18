import 'dart:async';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';

enum TipoEnemigo { kamikaze, sniper, healer, divisor, escudo }

class Enemigo extends SpriteAnimationComponent
    with HasGameReference, CollisionCallbacks {
  final TipoEnemigo tipo;
  final double velocidad;
  final int puntos;
  int vida;

  Enemigo({
    required Vector2 position,
    this.tipo = TipoEnemigo.kamikaze,
    this.velocidad = 200,
    this.vida = 30,
    this.puntos = 100,
  }) : super(
          position: position,
          size: Vector2(160, 72),
          anchor: Anchor.center,
        );

  @override
  FutureOr<void> onLoad() async {
    super.onLoad();
    // debugMode = true;

    final spriteSheet = await game.images.load('enemigo.png');

    animation = SpriteAnimation.fromFrameData(
      spriteSheet,
      SpriteAnimationData.sequenced(
        amount: 12,
        stepTime: 0.08,
        textureSize: Vector2(120, 54),
        loop: true,
      ),
    );

    add(
      RectangleHitbox.relative(
        Vector2(0.7, 0.7),
        parentSize: size,
        anchor: Anchor.center,
      ),
    );
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Movimiento simple hacia abajo por ahora.
    position.y += velocidad * dt;

    // Se auto-elimina si sale de la pantalla por abajo.
    if (position.y - size.y / 2 > game.size.y) {
      removeFromParent();
    }
  }

  void recibirDano(int dano) {
    vida -= dano;
    if (vida <= 0) {
      morir();
    }
  }

  void morir() {
    // Aquí después conectamos: sumar puntos, animación de explosión, etc.
    removeFromParent();
  }

  @override
  void onCollisionStart(
    Set<Vector2> intersectionPoints,
    PositionComponent other,
  ) {
    super.onCollisionStart(intersectionPoints, other);
    // Aquí luego revisamos si "other is NavePrincipal" para dañar al jugador.
  }
}