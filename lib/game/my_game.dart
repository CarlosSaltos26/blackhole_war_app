import 'package:blackhole_war_app/components/background_item.dart';
import 'package:blackhole_war_app/components/boton_disparo.dart';
import 'package:blackhole_war_app/components/enemigo.dart';
import 'package:blackhole_war_app/components/land_item.dart';
import 'package:blackhole_war_app/components/logo_item.dart';
import 'package:blackhole_war_app/components/nave_principal.dart';
import 'package:blackhole_war_app/components/shadow_item.dart';
import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';

class MyGame extends FlameGame with HasCollisionDetection {
  

  // Medidas base del diseño que hice en Ilustrador

  static const double designWidth = 1080;
  static const double designHeight = 1920;

  late final NavePrincipal _navePrincipal; // <-- guardamos la referencia

  MyGame()
      : super(
          camera: CameraComponent.withFixedResolution(
            width: designWidth,
            height: designHeight,
          ),
        );

  

  // Esto es para limpiar el canvas cada vez que se ejecuta el ticker
  @override
  Color backgroundColor() => Colors.transparent;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Con esto, world (0,0) queda en la esquina superior izquierda,

    camera.viewfinder.anchor = Anchor.topLeft;


    await world.add(BackgroundItem());
    await world.add(ShadowItem());
    await world.add(LandItem());
    await world.add(LogoItem());

    _navePrincipal = NavePrincipal();
    await world.add(_navePrincipal);

    camera.viewport.add(
      BotonDisparo(
        position: Vector2(designWidth - 160, designHeight - 260),
        onFireStart: () => _navePrincipal.disparar(),
        continuousFire: true,
        fireRate: 6,
      ),
    );

    await world.add(Enemigo(position: Vector2(540, 0)));





  }

  // Logica del juego: movimiento, fisica, colisiones, etc
  @override
  void update(double dt) {
    super.update(dt);
  }
}