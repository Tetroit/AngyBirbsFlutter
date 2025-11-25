abstract class LevelEvent {
  const LevelEvent();
}

class ScoreAddedEvent extends LevelEvent {
  final int score;
  const ScoreAddedEvent(this.score);
}

class PigKilledEvent extends LevelEvent {
  const PigKilledEvent();
}

class LevelStarted extends LevelEvent {
  const LevelStarted();
}
class LevelComplete extends LevelEvent {
  const LevelComplete();
}
class LevelFailed extends LevelEvent {
  const LevelFailed();
}
class BirdFired extends LevelEvent {
  const BirdFired();
}
class BirdErased extends LevelEvent {
  const BirdErased();
}
class LevelReset extends LevelEvent {
  const LevelReset();
}