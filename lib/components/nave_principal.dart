import 'dart:async';

import 'package:blackhole_war_app/components/bala.dart';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:sensors_plus/sensors_plus.dart';

class NavePrincipal extends SpriteComponent with HasGameReference {
  NavePrincipal()
      : super(
          size: Vector2(90, 149),
          anchor: Anchor.center,
          position: Vector2(540, 1610),
        );

  // --- Configuración de movimiento ---
  static const double _sensibilidad = 450.0; // qué tan rápido se mueve
  static const double _zonaMuerta = 0.05; 
  static const double _suavizado = 8.0; 

  StreamSubscription<AccelerometerEvent>? _accelSub;
  double _inclinacionX = 0.0; // valor crudo del sensor
  double _velocidadX = 0.0; // velocidad suavizada actual

  // Límites de movimiento (ajusta según el ancho jugable real)
  double get _limiteIzq => size.x / 2;
  double get _limiteDer => 1080 - size.x / 2;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    sprite = await game.loadSprite('nave.png');
    add(RectangleHitbox(
      size: Vector2(size.x * 0.7, size.y * 0.7),
      anchor: Anchor.center,
      position: size / 2,
    ));
  }

  @override
  void onMount() {
    super.onMount();
    _accelSub = accelerometerEventStream().listen((event) {
      // event.x: negativo al inclinar a la derecha, positivo a la izquierda
      // (depende de la orientación del dispositivo)
      _inclinacionX = event.x;
    });
  }

  @override
  void onRemove() {
    _accelSub?.cancel();
    _accelSub = null;
    super.onRemove();
  }

  @override
  void update(double dt) {
    super.update(dt);

    _tiempoDesdeUltimoDisparo += dt;

    // Zona muerta: si la inclinación es muy chica, no se mueve
    double inclinacionEfectiva = _inclinacionX.abs() < _zonaMuerta
        ? 0.0
        : _inclinacionX;

    // Velocidad objetivo según inclinación
    // Nota el signo negativo: al inclinar el celular a la derecha
    // (event.x negativo), la nave debe moverse a la derecha (x positivo)
    double velocidadObjetivo = -inclinacionEfectiva * _sensibilidad;

    // Suavizado para que no se sienta "brincoso"
    _velocidadX += (velocidadObjetivo - _velocidadX) * (_suavizado * dt).clamp(0.0, 1.0);

    position.x += _velocidadX * dt;

    // Clamp para que no se salga de la pantalla
    position.x = position.x.clamp(_limiteIzq, _limiteDer);
  }


  // --- Disparo ---
  static const double _cadenciaDisparo = 0.18; // segundos entre disparos
  double _tiempoDesdeUltimoDisparo = _cadenciaDisparo; // permite disparar de inmediato

  void disparar() {
    if (_tiempoDesdeUltimoDisparo < _cadenciaDisparo) return;
    _tiempoDesdeUltimoDisparo = 0;

    final bala = Bala(
      position: Vector2(position.x, position.y - size.y / 2),
    );

    parent?.add(bala);
  }


}