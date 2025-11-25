import 'dart:async';

import 'package:flame/components.dart' as Components;
import 'package:flame_forge2d/flame_forge2d.dart';
import 'package:flame_bloc/flame_bloc.dart';
import 'package:flutter_application_1/bloc/bloc.dart';
import 'package:flutter_application_1/physics/physics.dart';

class Level extends Forge2DWorld with 
FlameBlocListenable<LevelBloc, LevelState>,
FlameBlocReader<LevelBloc, LevelState>, Components.HasGameReference {

  final slingShotPosition = Vector2(-200, 180);
  late LevelBloc levelBloc;
  //birds pool
  List<Bird> birds = List.empty();

  Level() : super(){
    levelBloc = LevelBloc(initialPigs: 4, initialBirds: 2);
  }

  void restart(){
    removeAll(children);
    buildLevel();
    levelBloc.add(LevelReset());
    levelBloc.add(LevelStarted());
    nextBird();
  }


  void buildLevel(){

    birds = [
      Bird(initPosition: Vector2(-200, 240), radius: 10),
      Bird(initPosition: Vector2(-230, 240), radius: 10)
    ];
    
    addAll([
      Ground(),
      Block(initPosition: Vector2(20, 230), rotation: 0, size: Vector2(10, 40)),
      Block(initPosition: Vector2(60, 230), rotation: 0, size: Vector2(10, 40)),
      Block(initPosition: Vector2(40, 205), rotation: 0, size: Vector2(50, 10)),
      Block(initPosition: Vector2(20, 180), rotation: 0, size: Vector2(10, 40)),
      Block(initPosition: Vector2(60, 180), rotation: 0, size: Vector2(10, 40)),
      Block(initPosition: Vector2(40, 155), rotation: 0, size: Vector2(50, 10)),
      Block(initPosition: Vector2(20, 130), rotation: 0, size: Vector2(10, 40)),
      Block(initPosition: Vector2(60, 130), rotation: 0, size: Vector2(10, 40)),
      Block(initPosition: Vector2(40, 105), rotation: 0, size: Vector2(50, 10)),
      Block(initPosition: Vector2(20, 80), rotation: 0, size: Vector2(10, 40)),
      Block(initPosition: Vector2(60, 80), rotation: 0, size: Vector2(10, 40)),
      Block(initPosition: Vector2(40, 55), rotation: 0, size: Vector2(50, 10)),
      Pig(initPosition: Vector2(40, 235), radius: 15),
      Pig(initPosition: Vector2(40, 185), radius: 15),
      Pig(initPosition: Vector2(40, 135), radius: 15),
      Pig(initPosition: Vector2(40, 85), radius: 15),
    ]);
    addAll(birds);
  }

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    restart();
  }

  @override
  void onNewState(LevelState state) {

    if (state.pigsLeft == 0 && state.status == LevelStatus.playing){
      levelBloc.add(const LevelComplete());
      game.overlays.add('LevelComplete');
      print('u win');
    }
    if (state.birdsLeft == 0 && state.status == LevelStatus.playing){
      levelBloc.add(const LevelFailed());
      game.overlays.add('GameOver');
      print('u lose');
    }

    if (state.birdFiresLeft < birds.length) {
      birds.removeAt(0);
      nextBird();
    }
  }

  void nextBird() async {
    if (birds.isEmpty) {
      return;
    }
    await birds[0].whenLoaded;
    birds[0].body.setTransform(slingShotPosition, 0);
  }
}