/// Abstract notification service interface
abstract class NotificationService {
  /// Initialize the notification service
  Future<void> initialize();

  /// Request permission for notifications (iOS)
  Future<bool> requestPermission();

  /// Check if notifications are permitted
  Future<bool> areNotificationsEnabled();

  /// Show a notification immediately
  Future<void> showNotification({
    required int id,
    required String title,
    required String body,
    String? payload,
  });

  /// Schedule a notification for a specific time
  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledTime,
    String? payload,
  });

  /// Schedule a periodic notification
  Future<void> schedulePeriodicNotification({
    required int id,
    required String title,
    required String body,
    required Duration interval,
    String? payload,
  });

  /// Cancel a specific notification
  Future<void> cancelNotification(int id);

  /// Cancel all notifications
  Future<void> cancelAllNotifications();

  /// Get pending notifications
  Future<List<dynamic>> getPendingNotifications();
}
