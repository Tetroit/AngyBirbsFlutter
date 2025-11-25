
import 'dart:async';
import 'dart:math';

import 'package:flame/effects.dart';
import 'package:flame/events.dart';
import 'package:flame_forge2d/flame_forge2d.dart';
import 'package:flutter/material.dart';
import 'package:flame_bloc/flame_bloc.dart';
import 'package:flutter_application_1/angy_birbs.dart';
import 'package:flutter_application_1/bloc/bloc.dart';
import 'package:flutter_application_1/effects/bird_pop.dart';

class Bird extends BodyComponent with ContactCallbacks, DragCallbacks, 
FlameBlocReader<LevelBloc, LevelState> {

  final double maxDistance = 50.0;
  final double eraseTime = 10.0;
  Vector2 initPosition;
  Vector2 lastPosition = Vector2(0, 0); //used to save last frame's pos so that particles appear in the right position
  double radius;
  Vector2 dragStartPos = Vector2(0, 0);
  Vector2 dragDisplacement = Vector2(0, 0);
  double launchStrength;
  bool dragAllowed = true;
  final Completer<void> bodyCreated = Completer<void>();
  Future<void> get whenLoaded => bodyCreated.future;

  Bird({
    required this.initPosition, 
    required this.radius, 
    this.launchStrength = 4,
  }) : super();
  
  Random rnd = Random();
  Vector2 randomVector2() => (Vector2.random(rnd) - Vector2.random(rnd)) * 200;

  @override
  Body createBody() {
    
    final shape = CircleShape(radius: radius, position: Vector2.zero());

    final bodyDef = BodyDef(
      type: BodyType.kinematic,
      position: initPosition,
      userData: this,
    );
    return world.createBody(bodyDef)
      ..createFixture(FixtureDef(shape))
      ..setActive(false);
  }

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    bodyCreated.complete();
  }
  
  @override
  void render(Canvas canvas) {
    
    //I will make so that the bird is facing velocity direction with custom transforms
    double angle = 
    body.linearVelocity.angleTo(Vector2(1, 0)) 
    * (body.linearVelocity.y < 0 ? 1 : -1) 
    + body.angle;
    Matrix4 customTransform = Matrix4(
      cos(angle), -sin(angle), 0, 0, 
      sin(angle), cos(angle), 0, 0, 
      0, 0, 1, 0, 
      0, 0, 0, 1);
    canvas.transform(customTransform.storage);

    canvas.drawCircle(Offset.zero, radius, Paint()..color = Colors.red);
    canvas.drawCircle(Offset(10,0), radius/3, Paint()..color = Colors.white);
    canvas.drawCircle(Offset(0,10), radius/3, Paint()..color = Colors.black);
    
    customTransform.invert();
    canvas.transform(customTransform.storage);
  }

  @override
  void onDragStart(DragStartEvent event) {
    super.onDragStart(event);
    if (!dragAllowed){
      return;
    }
    dragStartPos = camera.globalToLocal(event.canvasPosition);
  }

  @override
  void onDragUpdate(DragUpdateEvent event) {
    super.onDragUpdate(event);
    if (!dragAllowed){
      return;
    }
    Vector2 pos = camera.globalToLocal(event.canvasEndPosition);
    dragDisplacement = pos - dragStartPos;
    Vector2 dir = dragDisplacement.normalized();
    double distance = dragDisplacement.length;
    if (distance > maxDistance){
      dragDisplacement = dir * maxDistance;
    }

    body.setTransform(dragStartPos + dragDisplacement, 0);
  }

  @override
  void onDragEnd(DragEndEvent event) {
    super.onDragEnd(event);
    if (!dragAllowed){
      return;
    }
    launch(-dragDisplacement * launchStrength);
  }

  @override
  void update(double dt) {
    lastPosition = position;
    super.update(dt);
  }
  void setReady(Vector2 position)
  {
    body.setTransform(position, 0);
  }
  void launch(Vector2 impulse) {
    if (!dragAllowed) return; // already launched

    final position = body.position.clone();
    final angle = body.angle;

    world.destroyBody(body);

    final dynamicBodyDef = BodyDef(
      position: position,
      angle: angle,
      type: BodyType.dynamic,
      linearVelocity: impulse,
      bullet: true,
      userData: this,
    );
    final shape = CircleShape(radius: radius);
    final fixtureDef = FixtureDef(
      shape,
      density: 2.0,      // important! gives the bird mass → realistic physics
      restitution: 0.2,  // bounciness
      friction: 0.4,
    );

    body = world.createBody(dynamicBodyDef)..createFixture(fixtureDef);
    dragAllowed = false;
    (game as AngyBirbsGame).getCurrentLevelBloc().add(BirdFired());

    add(RemoveEffect(
      delay: eraseTime,
      onComplete: () {
        parent!.add(BirdPopEffect(position: lastPosition));
        (game as AngyBirbsGame).getCurrentLevelBloc().add(BirdErased());
      }
    ));
  }
}