import 'dart:async' as async;
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'timer_provider.g.dart';

/// Timer status enum
enum TimerStatus {
  /// Timer hasn't been started yet
  initial,

  /// Timer is currently running
  running,

  /// Timer is paused
  paused,

  /// Timer has completed
  completed,
}

/// Session type enum
enum SessionType {
  work,
  shortBreak,
  longBreak;

  String get displayName {
    switch (this) {
      case SessionType.work:
        return 'Work';
      case SessionType.shortBreak:
        return 'Short Break';
      case SessionType.longBreak:
        return 'Long Break';
    }
  }

  int get defaultDuration {
    switch (this) {
      case SessionType.work:
        return 1500; // 25 minutes
      case SessionType.shortBreak:
        return 300; // 5 minutes
      case SessionType.longBreak:
        return 900; // 15 minutes
    }
  }
}

/// Timer state class
class TimerState {
  const TimerState({
    this.remainingSeconds = 1500, // 25 minutes
    this.status = TimerStatus.initial,
    this.sessionType = SessionType.work,
    this.completedSessions = 0,
    this.targetDuration = 1500,
  });

  final int remainingSeconds;
  final TimerStatus status;
  final SessionType sessionType;
  final int completedSessions;
  final int targetDuration;

  TimerState copyWith({
    int? remainingSeconds,
    TimerStatus? status,
    SessionType? sessionType,
    int? completedSessions,
    int? targetDuration,
  }) {
    return TimerState(
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      status: status ?? this.status,
      sessionType: sessionType ?? this.sessionType,
      completedSessions: completedSessions ?? this.completedSessions,
      targetDuration: targetDuration ?? this.targetDuration,
    );
  }

  /// Format remaining time as MM:SS
  String get formattedTime {
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;
    final minutesStr = minutes.toString().padLeft(2, '0');
    final secondsStr = seconds.toString().padLeft(2, '0');
    return '$minutesStr:$secondsStr';
  }

  /// Calculate progress (0.0 to 1.0)
  double get progress => (targetDuration - remainingSeconds) / targetDuration;

  /// Get session progress percentage
  int get progressPercentage => (progress * 100).round();
}

/// Timer provider using Riverpod
@riverpod
class Timer extends _$Timer {
  async.Timer? _timer;
  static const int sessionsPerLongBreak = 4;

  @override
  TimerState build() {
    ref.onDispose(() {
      _timer?.cancel();
    });
    return const TimerState();
  }

  /// Start the timer
  void startTimer() {
    if (_timer != null && _timer!.isActive) return;

    state = state.copyWith(status: TimerStatus.running);

    _timer = async.Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.remainingSeconds > 0) {
        state = state.copyWith(
          remainingSeconds: state.remainingSeconds - 1,
        );
      } else {
        completeSession();
      }
    });
  }

  /// Pause the timer
  void pauseTimer() {
    _timer?.cancel();
    state = state.copyWith(status: TimerStatus.paused);
  }

  /// Reset the timer to initial state
  void resetTimer() {
    _timer?.cancel();
    state = state.copyWith(
      remainingSeconds: state.targetDuration,
      status: TimerStatus.initial,
    );
  }

  /// Skip to the next session
  void skipSession() {
    _timer?.cancel();

    final nextType = _getNextSessionType(state.sessionType);
    final duration = nextType.defaultDuration;

    state = TimerState(
      remainingSeconds: duration,
      targetDuration: duration,
      sessionType: nextType,
      status: TimerStatus.initial,
      completedSessions: state.completedSessions,
    );
  }

  /// Complete the current session
  void completeSession() {
    _timer?.cancel();

    final newCompletedSessions = state.sessionType == SessionType.work
        ? state.completedSessions + 1
        : state.completedSessions;

    // Determine next session type
    final nextType = _getNextSessionType(state.sessionType);
    final duration = nextType.defaultDuration;

    state = state.copyWith(
      status: TimerStatus.completed,
      completedSessions: newCompletedSessions,
      sessionType: nextType,
      remainingSeconds: duration,
      targetDuration: duration,
    );

    // TODO: Play notification sound
    // TODO: Show notification
  }

  /// Set the session type manually
  void setSessionType(SessionType type) {
    _timer?.cancel();

    final duration = type.defaultDuration;

    state = TimerState(
      remainingSeconds: duration,
      targetDuration: duration,
      sessionType: type,
      status: TimerStatus.initial,
      completedSessions: state.completedSessions,
    );
  }

  /// Set a custom duration in minutes
  void setCustomDuration(int minutes) {
    final seconds = minutes * 60;
    _timer?.cancel();
    state = state.copyWith(
      targetDuration: seconds,
      remainingSeconds: seconds,
    );
  }

  /// Get the next session type based on current type and completed sessions
  SessionType _getNextSessionType(SessionType currentType) {
    if (currentType == SessionType.work) {
      // After work, check if it's time for a long break
      if ((state.completedSessions + 1) % sessionsPerLongBreak == 0) {
        return SessionType.longBreak;
      } else {
        return SessionType.shortBreak;
      }
    } else {
      // After any break, go back to work
      return SessionType.work;
    }
  }
}

/// Convenience provider for timer state
final timerStateProvider = timerProvider;
