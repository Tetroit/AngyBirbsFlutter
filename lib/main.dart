import 'package:flame/game.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/angy_birbs.dart';
import 'package:flutter_application_1/overlays/lose_screen.dart';
import 'package:flutter_application_1/overlays/win_screen.dart';

void main() {
  runApp(
    GameWidget(
      game: AngyBirbsGame(),
      overlayBuilderMap: {
        'GameOver': (context, game) => GameOverOverlay(game: game as AngyBirbsGame),
        'LevelComplete': (context, game) => LevelCompleteOverlay(game: game as AngyBirbsGame),
      },
    ),
  );
}