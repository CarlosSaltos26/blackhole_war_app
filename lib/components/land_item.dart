import 'package:flame/components.dart';

class LandItem extends SpriteComponent with HasGameReference {

@override
Future<void> onLoad() async{

  await super.onLoad();
  sprite = await Sprite.load('plataforma.png');

  size = Vector2(1035, 340);
  position = Vector2(23, 1550);
}


}