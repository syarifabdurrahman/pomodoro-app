import 'package:equatable/equatable.dart';

/// Pomodoro session entity representing a completed timer session
class PomodoroSession extends Equatable {
  /// Unique identifier for the session
  final String id;

  /// Type of session (work, short break, long break)
  final SessionType type;

  /// Start time of the session
  final DateTime startTime;

  /// End time of the session
  final DateTime endTime;

  /// Duration of the session in seconds
  final int duration;

  /// Whether the session was completed (not skipped)
  final bool completed;

  const PomodoroSession({
    required this.id,
    required this.type,
    required this.startTime,
    required this.endTime,
    required this.duration,
    this.completed = true,
  });

  /// Calculate the actual duration of the session
  Duration get actualDuration => endTime.difference(startTime);

  @override
  List<Object?> get props => [id, type, startTime, endTime, duration, completed];
}

/// Type of Pomodoro session
enum SessionType {
  /// Work session (typically 25 minutes)
  work,

  /// Short break (typically 5 minutes)
  shortBreak,

  /// Long break (typically 15 minutes)
  longBreak;

  /// Display name for the session type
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

  /// Default duration in seconds for each session type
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
