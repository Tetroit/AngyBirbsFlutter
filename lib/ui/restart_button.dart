
import 'package:flame/components.dart';
import 'package:flame/input.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/angy_birbs.dart';


class RestartButton extends HudButtonComponent {

  RestartButton() : super();
  @override
  Future<void> onLoad() async {
    await super.onLoad();

    final buttonSize = Vector2(140, 70);

    final normalPaint = Paint()
      ..color = Colors.amberAccent
      ..style = PaintingStyle.fill;
    button = RectangleComponent(
      size: buttonSize,
      paint: normalPaint,
      anchor: Anchor.center,
    );

    final pressedPaint = Paint()
      ..color = Colors.amber
      ..style = PaintingStyle.fill;
    buttonDown = RectangleComponent(
      size: buttonSize,
      paint: pressedPaint,
      anchor: Anchor.center,
    );

    size = buttonSize;

    final textStyle = const TextStyle(
      color: Colors.white,
      fontSize: 22,
      fontWeight: FontWeight.bold,
      shadows: [
        Shadow(
          offset: Offset(1, 1),
          blurRadius: 2,
          color: Colors.black54,
        ),
      ],
    );
    
    final textRenderer = TextPaint(style: textStyle);
    add(TextComponent(
      text: 'RESTART',
      textRenderer: textRenderer,
      anchor: Anchor.center,
      position: size / 2,
    ));

    onReleased = _restartGame;
  }

  void _restartGame() {
    (game as AngyBirbsGame).restartLevel();
  }
}