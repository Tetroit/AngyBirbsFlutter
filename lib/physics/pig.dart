import 'package:flame_forge2d/flame_forge2d.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/angy_birbs.dart';
import 'package:flutter_application_1/bloc/level_events.dart';
import 'package:flutter_application_1/effects/pig_explode.dart';
import 'package:flutter_application_1/physics/physics.dart';
import 'package:flutter_application_1/effects/score_popup.dart';

class Pig extends Destructable {

  final Vector2 initPosition;
  final double radius;

  Pig({required this.initPosition, required this.radius}) : super(){
    setHealth(100);
    score = 5000;
  }

  @override
  Body createBody() {
    final shape = CircleShape(radius: radius, position: Vector2.zero());

    final bodyDef = BodyDef(
      type: BodyType.dynamic,
      position: initPosition,
      userData: this,
    );

    return world.createBody(bodyDef)
      ..createFixture(FixtureDef(shape));
  }

  @override
  void render(Canvas canvas) {
    canvas.drawCircle(Offset.zero, radius, Paint()..color = Colors.lightGreen);
  }

  @override
  void onDestroy() {
    (game as AngyBirbsGame).getCurrentLevelBloc().add(const PigKilledEvent());
    parent?.add(PigExplode(position: position));
    super.onDestroy();
  }

  @override
  void onDamageTaken(double damage) {
    
    final score = giveScore(ratio: damage/initialHealth);
    (game as AngyBirbsGame).getCurrentLevelBloc().add(ScoreAddedEvent(score));
    parent?.add(ScorePopup(giveScore(ratio: damage/initialHealth), position, color: Colors.limeAccent));
    super.onDamageTaken(damage);
  }
}