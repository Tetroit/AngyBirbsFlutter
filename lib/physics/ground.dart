import 'package:flame_forge2d/flame_forge2d.dart';
import 'package:flutter/material.dart';

class Ground extends BodyComponent {
  @override
  Body createBody() {
    final shape = PolygonShape()
      ..setAsBox(500, 150, Vector2.zero(), 0);

    final bodyDef = BodyDef(
      type: BodyType.static,
      position: Vector2(0, 400),
      userData: this,
    );

    return world.createBody(bodyDef)
      ..createFixture(FixtureDef(shape)..friction=0.8);
  }

  @override
  void render(Canvas canvas) {
    canvas.drawRect(
      Rect.fromCenter(center: Offset.zero, width: 1000, height: 300),
      Paint()..color = Colors.brown,
    );
  }
}