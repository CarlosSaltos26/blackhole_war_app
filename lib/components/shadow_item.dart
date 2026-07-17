import 'package:flame/components.dart';

class ShadowItem extends SpriteComponent with HasGameReference {

  @override
  Future<void> onLoad() async{
    await super.onLoad();

    sprite = await Sprite.load('sombra.png');

    size     = Vector2(1080, 175);
    position = Vector2(0, 1745);
    anchor   = Anchor.topLeft;
  }

  // @override
  // void update(double dt) {
  //   super.update(dt);
  //   // movimiento, colisiones, etc.
  // }


}