import 'dart:math';

import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flame/text.dart';
import 'package:flutter/material.dart';

class ScorePopup extends TextComponent {
  
  final int scoreValue;
  final Color color;
  final double popupSize;

  late final TextPaint paint;

  ScorePopup(this.scoreValue, Vector2 position, {
    this.color = Colors.amber, 
    this.popupSize = 10.0
  }) : super(
    text: '$scoreValue',
    position: position,
    anchor: Anchor.center,
  ){
    paint = TextPaint(
      style: TextStyle (
        fontSize: log(1 + scoreValue) * 2.0,
        fontWeight: FontWeight.bold,
        color: color
      )
    );
  }
  @override
  Future<void> onLoad() async {
    super.onLoad();

    textRenderer = paint;

    double popupDuration = 2.0;
    add(MoveByEffect(
      Vector2(0, -60),
      EffectController(
        duration: popupDuration,
        curve: Curves.easeOut,
      )
    ));
    // add(OpacityEffect.fadeOut(EffectController(duration: popupDuration)));
    add(RemoveEffect(delay: popupDuration + 0.1));
  }
}