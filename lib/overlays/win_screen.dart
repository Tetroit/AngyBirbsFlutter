import 'package:flutter/material.dart';
import 'package:flutter_application_1/angy_birbs.dart';

class LevelCompleteOverlay extends StatelessWidget {
  final AngyBirbsGame game;
  const LevelCompleteOverlay({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black54, // Semi-transparent background
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Level complete',
              style: TextStyle(fontSize: 48, color: Colors.amberAccent),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: 200,
              height: 60,
              child: ElevatedButton(
                onPressed: () {
                  game.overlays.remove('LevelComplete');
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