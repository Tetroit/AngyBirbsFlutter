import 'package:flutter/material.dart';
import 'package:flutter_application_1/angy_birbs.dart';

class GameOverOverlay extends StatelessWidget {
  final AngyBirbsGame game;
  const GameOverOverlay({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black54,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'You lost',
              style: TextStyle(fontSize: 48, color: Colors.redAccent),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: 200,
              height: 60,
              child: ElevatedButton(
                onPressed: () {
                  game.overlays.remove('GameOver');
                  game.restartLevel();
                },
                child: const Text('Restart', style: TextStyle(fontSize: 24)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}