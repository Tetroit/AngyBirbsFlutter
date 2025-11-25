import 'package:flame_audio/flame_audio.dart';
import 'package:flame_forge2d/flame_forge2d.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/effects/score_popup.dart';
import 'package:flutter_application_1/physics/destructable.dart';
import 'package:flutter_application_1/bloc/bloc.dart';
import 'package:flutter_application_1/angy_birbs.dart';

class Block extends Destructable {

  final Vector2 initPosition;
  final double rotation; 
  final Vector2 size;
  final Color color = Colors.blueGrey;
  late final Paint _paint;
  
  Block({required this.initPosition, required this.rotation, required this.size}) : super(){
    _paint = Paint()..color = color;
    paint = _paint;
    setHealth(1000);
    score = 500;
  }

  @override
  Body createBody() {
    
    //print('$this created');
    final shape = PolygonShape()
    ..setAsBox(
      size.x/2, 
      size.y/2, 
      Vector2.zero(), 
      rotation
    );

    final bodyDef = BodyDef(
      type: BodyType.dynamic,
      position: initPosition,
      userData: this,
    );

    return world.createBody(bodyDef)
      ..createFixture(FixtureDef(shape)..friction = 0.5);
  }

  @override 
  void onDamageTaken(double damage) {
    
    final score = giveScore(ratio: damage/initialHealth);
    (game as AngyBirbsGame).getCurrentLevelBloc().add(ScoreAddedEvent(score));
    (game as AngyBirbsGame).playStoneHitSfx();
    parent?.add(ScorePopup(giveScore(ratio: damage/initialHealth), position, color: Colors.cyanAccent));
    super.onDamageTaken(damage);
  }

  @override
  void onDestroy() {
    parent?.add(ScorePopup(score, position, color: Colors.cyanAccent));
    (game as AngyBirbsGame).playStoneBreakSfx();
    FlameAudio.play('stone_break.mp3');
    super.onDestroy();
  }
}