import 'package:flame/components.dart';

class LogoItem extends SpriteComponent with HasGameReference {

@override
Future<void> onLoad() async{
  await super.onLoad();
  sprite =  await Sprite.load('logoBN.png');

  size = Vector2(103, 111);
  position = Vector2(10, 1800);
 
}


}