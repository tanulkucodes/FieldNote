import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'focus_providers.g.dart';

enum FocusState {
  idle,
  running,
  paused,
  completed,
}

class FocusSession {
  final int durationMinutes;
  final int remainingSeconds;
  final FocusState state;
  final DateTime? startedAt;

  FocusSession({
    required this.durationMinutes,
    required this.remainingSeconds,
    required this.state,
    this.startedAt,
  });

  FocusSession copyWith({
    int? durationMinutes,
    int? remainingSeconds,
    FocusState? state,
    DateTime? startedAt,
  }) {
    return FocusSession(
      durationMinutes: durationMinutes ?? this.durationMinutes,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      state: state ?? this.state,
      startedAt: startedAt ?? this.startedAt,
    );
  }

  double get progress {
    final totalSeconds = durationMinutes * 60;
    return (totalSeconds - remainingSeconds) / totalSeconds;
  }

  String get formattedTime {
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }
}

@riverpod
class Focus extends _$Focus {
  Timer? _timer;

  @override
  FocusSession build() {
    ref.onDispose(() {
      _timer?.cancel();
    });

    return FocusSession(
      durationMinutes: 25,
      remainingSeconds: 25 * 60,
      state: FocusState.idle,
    );
  }

  void setDuration(int minutes) {
    if (state.state != FocusState.idle) return;
    
    state = FocusSession(
      durationMinutes: minutes,
      remainingSeconds: minutes * 60,
      state: FocusState.idle,
    );
  }

  void start() {
    if (state.state == FocusState.running) return;

    state = state.copyWith(
      state: FocusState.running,
      startedAt: DateTime.now(),
    );

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (state.remainingSeconds > 0) {
        state = state.copyWith(
          remainingSeconds: state.remainingSeconds - 1,
        );
      } else {
        _complete();
      }
    });
  }

  void pause() {
    if (state.state != FocusState.running) return;

    _timer?.cancel();
    state = state.copyWith(state: FocusState.paused);
  }

  void resume() {
    if (state.state != FocusState.paused) return;
    start();
  }

  void stop() {
    _timer?.cancel();
    state = FocusSession(
      durationMinutes: state.durationMinutes,
      remainingSeconds: state.durationMinutes * 60,
      state: FocusState.idle,
    );
  }

  void _complete() {
    _timer?.cancel();
    state = state.copyWith(state: FocusState.completed);
    
    // TODO: Save focus session to database
    // TODO: Show notification
  }

  void reset() {
    _timer?.cancel();
    state = FocusSession(
      durationMinutes: state.durationMinutes,
      remainingSeconds: state.durationMinutes * 60,
      state: FocusState.idle,
    );
  }
}
