import '../entities/app_notification.dart';

/// Contract for the notifications repository.
abstract class NotificationsRepository {
  /// Loads the available Notifications.
  Future<List<AppNotification>> getNotifications();

  /// MarkNotificationRead.
  Future<void> markNotificationRead(AppNotification appNotification);
}
