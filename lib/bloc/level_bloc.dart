import 'package:flutter_bloc/flutter_bloc.dart';
import 'level_events.dart';

enum LevelStatus {
  none,
  playing, 
  win, 
  lose
}
class LevelState {
  final bool canLaunch;
  final int pigsLeft;
  final int score;
  final int birdsLeft;
  final int birdFiresLeft;
  final LevelStatus status;

  const LevelState({
    this.canLaunch = true,
    this.score = 0,
    this.pigsLeft = 0,
    this.birdsLeft = 0,
    this.birdFiresLeft = 0,
    this.status = LevelStatus.playing,
  });

  const LevelState.empty(int pigs, int birdsLeft)
    : this(
        canLaunch: true,
        score: 0,
        pigsLeft: pigs,
        birdsLeft: birdsLeft,
        birdFiresLeft: birdsLeft,
        status: LevelStatus.none,
      );
  LevelState copyWith({
  int? score,
  int? pigsLeft,
  int? birdsLeft,
  int? birdFiresLeft,
  LevelStatus? status,
  }) {
    return LevelState(
      score: score ?? this.score,
      status: status ?? this.status,
      pigsLeft: pigsLeft ?? this.pigsLeft,
      birdsLeft: birdsLeft ?? this.birdsLeft,
      birdFiresLeft: birdFiresLeft ?? this.birdFiresLeft,
      canLaunch: canLaunch,
    );
  }
}

class LevelBloc extends Bloc<LevelEvent, LevelState> {
  
  final int initialPigs;
  final int initialBirds;
  LevelBloc({required this.initialPigs, required this.initialBirds}) : 
  super(LevelState.empty(initialPigs, initialBirds)) {
    
    on<ScoreAddedEvent>(
      (event, emit) => emit(
        state.copyWith(score: state.score + event.score),
      ),
    );
    
    on<PigKilledEvent>(
      (event, emit) => emit(
        state.copyWith(pigsLeft: state.pigsLeft - 1),
      ),
    );

    on<LevelFailed>(
      (event, emit) => emit(
        state.copyWith(status: LevelStatus.lose),
      ),
    );
    on<LevelComplete>(
      (event, emit) => emit(
        state.copyWith(status: LevelStatus.win),
      ),
    );
    on<LevelStarted>(
      (event, emit) => emit(
        state.copyWith(status: LevelStatus.playing),
      ),
    );
    on<LevelReset>(
      (event, emit) => emit(LevelState.empty(
        initialPigs,
        initialBirds,
      ))
    );
    on<BirdFired>(
      (event, emit) => emit(
        state.copyWith(birdFiresLeft: state.birdFiresLeft - 1),
      ),
    );
    on<BirdErased>(
      (event, emit) => emit(
        state.copyWith(birdsLeft: state.birdsLeft - 1),
      ),
    );
  }
}