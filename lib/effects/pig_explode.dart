import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flutter_application_1/angy_birbs.dart';

class PigExplode extends PositionComponent with HasGameReference<AngyBirbsGame> {
  PigExplode({required super.position}) : super(anchor: Anchor.center);

  final double duration = 1.0;
  @override
  Future<void> onLoad() async {
    final animation = await game.loadSpriteAnimation(
      'explosion.png',
      SpriteAnimationData.sequenced(
        amount: 32,
        stepTime: duration/31,
        textureSize: Vector2(150, 150),
        amountPerRow: 8,
      ),
    );
    final spriteAnimation = SpriteAnimationComponent(
      animation: animation,
      anchor: Anchor.center,
    );
    add(spriteAnimation);
    add(RemoveEffect(delay: duration));
  }
}