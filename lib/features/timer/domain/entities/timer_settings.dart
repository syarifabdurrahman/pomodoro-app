import 'package:equatable/equatable.dart';
import 'pomodoro_session.dart' show SessionType;

/// Timer settings entity containing user preferences
class TimerSettings extends Equatable {
  /// Work session duration in seconds
  final int workDuration;

  /// Short break duration in seconds
  final int shortBreakDuration;

  /// Long break duration in seconds
  final int longBreakDuration;

  /// Number of work sessions before a long break
  final int sessionsBeforeLongBreak;

  /// Whether sound is enabled
  final bool soundEnabled;

  /// Whether notifications are enabled
  final bool notificationsEnabled;

  /// Whether to auto-start the next session
  final bool autoStartSessions;

  /// Vibration intensity (0-100)
  final int vibrationIntensity;

  const TimerSettings({
    this.workDuration = 1500, // 25 minutes
    this.shortBreakDuration = 300, // 5 minutes
    this.longBreakDuration = 900, // 15 minutes
    this.sessionsBeforeLongBreak = 4,
    this.soundEnabled = true,
    this.notificationsEnabled = true,
    this.autoStartSessions = false,
    this.vibrationIntensity = 50,
  });

  /// Get duration for a specific session type
  int getDurationForSessionType(SessionType type) {
    switch (type) {
      case SessionType.work:
        return workDuration;
      case SessionType.shortBreak:
        return shortBreakDuration;
      case SessionType.longBreak:
        return longBreakDuration;
    }
  }

  TimerSettings copyWith({
    int? workDuration,
    int? shortBreakDuration,
    int? longBreakDuration,
    int? sessionsBeforeLongBreak,
    bool? soundEnabled,
    bool? notificationsEnabled,
    bool? autoStartSessions,
    int? vibrationIntensity,
  }) {
    return TimerSettings(
      workDuration: workDuration ?? this.workDuration,
      shortBreakDuration: shortBreakDuration ?? this.shortBreakDuration,
      longBreakDuration: longBreakDuration ?? this.longBreakDuration,
      sessionsBeforeLongBreak: sessionsBeforeLongBreak ?? this.sessionsBeforeLongBreak,
      soundEnabled: soundEnabled ?? this.soundEnabled,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      autoStartSessions: autoStartSessions ?? this.autoStartSessions,
      vibrationIntensity: vibrationIntensity ?? this.vibrationIntensity,
    );
  }

  @override
  List<Object?> get props => [
        workDuration,
        shortBreakDuration,
        longBreakDuration,
        sessionsBeforeLongBreak,
        soundEnabled,
        notificationsEnabled,
        autoStartSessions,
        vibrationIntensity,
      ];
}
