import 'dart:math';

import 'package:flame/effects.dart';
import 'package:flame_forge2d/flame_forge2d.dart';
import 'package:flutter/material.dart';
import 'package:flame_bloc/flame_bloc.dart';
import 'package:flutter_application_1/bloc/bloc.dart';
import 'package:flutter_application_1/traits/traits.dart';

class Destructable extends BodyComponent with ContactCallbacks, HasScore, HasHealth, 
FlameBlocReader<LevelBloc, LevelState> {

  
  final double damageThreshold = 50;
  final double damageMultiplier = 0.01;

  @override
  void beginContact (Object other, Contact contact) {

    //print('$this collided with $other');
    double impulse = body.mass * body.linearVelocity.length;
    Body? otherBody = (other is BodyComponent) ? other.body : null;
    if (otherBody != null && otherBody.bodyType != BodyType.static)
    {
      impulse += otherBody.mass * otherBody.linearVelocity.length;
    }

    takeDamage(impulse * damageMultiplier);
  }
  //destruction strategy callbacks
  void onDamageTaken(double damage)
  {
    //print('$this took $damage damage');
  }
  void onDestroy()
  {
    //print('$this destroyed');
  }
  void takeDamage(double damage) {
    if (damage > damageThreshold)
    {
      double takenDamage = min(health, damage);
      health -= takenDamage;
      onDamageTaken(takenDamage);
      if (health <= 0)
      {
        onDestroy();
        removeFromParent();
        health = 0;
      }
      damageEffect();
    }
  }
  void damageEffect(){
    
    //print('$this damage effect applied');
    final effect = ColorEffect(
      
      const Color(0xFFFF0000),
      EffectController(duration: 0.05, reverseDuration: 0.2),
    );
    add(effect);
  }
}