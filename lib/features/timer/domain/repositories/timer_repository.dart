import 'package:dartz/dartz.dart';
import 'package:pomodoro_app/core/errors/failures.dart';
import '../entities/pomodoro_session.dart';
import '../entities/timer_settings.dart';

/// Timer repository interface
abstract class TimerRepository {
  /// Get current timer settings
  Future<Either<Failure, TimerSettings>> getSettings();

  /// Save timer settings
  Future<Either<Failure, void>> saveSettings(TimerSettings settings);

  /// Get all completed sessions
  Future<Either<Failure, List<PomodoroSession>>> getSessions();

  /// Get sessions for a specific date range
  Future<Either<Failure, List<PomodoroSession>>> getSessionsByDateRange(
    DateTime start,
    DateTime end,
  );

  /// Save a completed session
  Future<Either<Failure, void>> saveSession(PomodoroSession session);

  /// Get today's completed sessions count
  Future<Either<Failure, int>> getTodayCompletedSessions();

  /// Get total focus time for today in seconds
  Future<Either<Failure, int>> getTodayFocusTime();

  /// Get current streak of completed work sessions
  Future<Either<Failure, int>> getCurrentStreak();

  /// Delete all sessions
  Future<Either<Failure, void>> clearAllSessions();
}
