/// App-wide constants used throughout the application
class AppConstants {
  AppConstants._();

  // Timer Durations (in seconds)
  static const int defaultWorkDuration = 1500; // 25 minutes
  static const int defaultShortBreakDuration = 300; // 5 minutes
  static const int defaultLongBreakDuration = 900; // 15 minutes

  // Session Settings
  static const int sessionsBeforeLongBreak = 4;

  // Storage Keys
  static const String keyThemeMode = 'theme_mode';
  static const String keyLocale = 'locale';
  static const String keyWorkDuration = 'work_duration';
  static const String keyShortBreakDuration = 'short_break_duration';
  static const String keyLongBreakDuration = 'long_break_duration';
  static const String keySoundEnabled = 'sound_enabled';
  static const String keyNotificationsEnabled = 'notifications_enabled';
  static const String keyCompletedSessions = 'completed_sessions';

  // Notification IDs
  static const int notificationIdTimerComplete = 1;
  static const int notificationIdBreakComplete = 2;

  // Animation Durations
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
  static const Duration timerAnimationDuration = Duration(milliseconds: 500);

  // Asset Paths
  static const String audioNotification = 'assets/audio/notification.mp3';
  static const String audioWorkComplete = 'assets/audio/work_complete.mp3';
  static const String audioBreakComplete = 'assets/audio/break_complete.mp3';
}
