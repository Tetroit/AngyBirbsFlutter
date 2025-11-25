import 'package:flame/components.dart';
import 'package:flame/input.dart';
import 'package:flame/text.dart';
import 'package:flame_bloc/flame_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/ui/restart_button.dart';
import 'package:flutter_application_1/angy_birbs.dart';
import 'package:flutter_application_1/bloc/bloc.dart';

class Hud extends PositionComponent with HasGameReference<AngyBirbsGame>, 
FlameBlocListenable<LevelBloc, LevelState>{
  late TextComponent scoreText;
  late TextComponent pigsText;
  late RestartButton restartButton;

  @override
  Future<void> onLoad() async {
    anchor = Anchor.topLeft;
    position = Vector2(20, 20);

    scoreText = TextComponent(
      text: 'Score: 0',
      textRenderer: TextPaint(
        style: const TextStyle(
          color: Color(0xFFFFFFFF),
          fontSize: 36,
          fontWeight: FontWeight.bold,
        ),
      ),
      anchor: Anchor.topLeft,
    );

    pigsText = TextComponent(
      text: 'Pigs: 0',
      textRenderer: TextPaint(
        style: const TextStyle(
          color: Color(0xFF00FF00), 
          fontSize: 32,
        ),
      ),
      anchor: Anchor.topLeft,
      position: Vector2(10, 50),
    );

    final restartButton = HudButtonComponent (
      button: RectangleComponent(
        size: Vector2(150, 50),
        paint: Paint()..color = Colors.amber,
        children: [
          TextComponent(
            text: "restart",

            textRenderer: TextPaint(
              style: const TextStyle(
                color: Colors.white,
                fontSize: 36,
                fontWeight: FontWeight.bold,
              ),
            ),
            position: Vector2(75, 25),
            anchor: Anchor.center,
          )
        ],
      ),
      onPressed: () {
        print("Button pressed!");
        game.restartLevel();
      },
      anchor: Anchor.topRight,
      position: Vector2(game.camera.viewport.size.x - 60, 20),

    );
    
    addAll([scoreText, pigsText, restartButton]);
  }

  @override
  void onNewState(state) {
    super.onNewState(state);
    scoreText.text = 'Score: ${state.score}';
    pigsText.text = 'Pigs: ${state.pigsLeft}';
  }
}