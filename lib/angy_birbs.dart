import 'dart:async';
import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:flame_forge2d/flame_forge2d.dart';
import 'package:flame_bloc/flame_bloc.dart';
import 'bloc/bloc.dart';
import 'ui/ui.dart';

import 'level.dart';

class AngyBirbsGame extends Forge2DGame with
DragCallbacks, HasCollisionDetection, TapCallbacks {

  bool musicStarted = false;
  @override
  Color backgroundColor() => const Color(0xff80aaee);
  
  static final Vector2 resolution = Vector2(1280, 720); 
  Level? currentLevel;
  FlameBlocProvider<LevelBloc, LevelState>? levelBlocProvider;
  late final Uri stoneCrackSfx;
  late final Uri stoneBreakSfx;
  late final Uri backgroundMusic;

  late AudioPool stoneHitPool;
  double sinceLastHit = 0;
  late AudioPool stoneBreakPool;

  AngyBirbsGame() : super(
    zoom: 1,
  );

  LevelBloc getCurrentLevelBloc(){
    return currentLevel!.levelBloc;
  }

  FutureOr<void> loadLevel(Level level) async {
    levelBlocProvider = FlameBlocProvider<LevelBloc, LevelState>.value(
      value: level.levelBloc,
    );
    await add(levelBlocProvider!);
    currentLevel = level;
    await levelBlocProvider!.add(Hud());
    await levelBlocProvider!.add(level);
  }

  @override
  FutureOr<void> onLoad() async {
    final level = Level()
    ..gravity = Vector2(0, 50);

    await loadLevel(level);
    
    world = level;
    camera = CameraComponent.withFixedResolution(width: resolution.x, height: resolution.y);
    super.onLoad();

    backgroundMusic = await FlameAudio.audioCache.load('soundtrack.mp3');
    stoneCrackSfx = await FlameAudio.audioCache.load('stone_hit.mp3');
    stoneBreakSfx = await FlameAudio.audioCache.load('stone_break.mp3');
    stoneHitPool = await FlameAudio.createPool(
      'stone_hit.mp3',
      minPlayers: 1,
      maxPlayers: 5,
    );
    stoneBreakPool = await FlameAudio.createPool(
      'stone_break.mp3',
      minPlayers: 1,
      maxPlayers: 5,
    );
    await FlameAudio.bgm.initialize();
    
  }

  @override
  void onTapDown(TapDownEvent event) {
    if (!musicStarted){
      FlameAudio.bgm.play('soundtrack.mp3', volume: 0.2);
      musicStarted = true;
    }
    super.onTapDown(event);
  }

  @override
  void update(double dt) {
    sinceLastHit += dt;
    super.update(dt);
  }


  void restartLevel()
  {
    currentLevel?.restart();
  }

  void playStoneBreakSfx(){
    stoneHitPool.start();
  }
  void playStoneHitSfx(){
    if (sinceLastHit > 1){
      stoneBreakPool.start(volume: 0.3);
      sinceLastHit = 0;
    }
  }
}