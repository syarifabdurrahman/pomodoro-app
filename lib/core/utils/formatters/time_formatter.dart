import 'package:intl/intl.dart';

/// Time formatting utilities
class TimeFormatter {
  TimeFormatter._();

  /// Formats seconds into MM:SS format
  static String formatDuration(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  /// Formats seconds into HH:MM:SS format
  static String formatDurationWithHours(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    final remainingSeconds = seconds % 60;

    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
    }
    return formatDuration(seconds);
  }

  /// Formats seconds into human-readable format (e.g., "25 min", "1h 30min")
  static String formatDurationReadable(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;

    if (hours > 0) {
      return '${hours}h ${minutes}min';
    }
    return '${minutes} min';
  }

  /// Formats DateTime into a readable date string
  static String formatDate(DateTime date) {
    return DateFormat('MMM d, yyyy').format(date);
  }

  /// Formats DateTime into a readable time string
  static String formatTime(DateTime time) {
    return DateFormat('HH:mm').format(time);
  }

  /// Formats DateTime into a readable date and time string
  static String formatDateTime(DateTime dateTime) {
    return DateFormat('MMM d, yyyy • HH:mm').format(dateTime);
  }

  /// Gets the day name from a DateTime
  static String getDayName(DateTime date) {
    return DateFormat('EEEE').format(date);
  }

  /// Gets the short month name from a DateTime
  static String getMonthName(DateTime date) {
    return DateFormat('MMM').format(date);
  }
}
