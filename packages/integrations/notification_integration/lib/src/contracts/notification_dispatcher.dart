import '../entities/notification_payload.dart';

/// Contract for dispatching notifications.
abstract class NotificationDispatcher {
  /// Requests presentation permissions.
  Future<void> requestPermissions();

  /// Initializes the dispatcher.
  Future<void> initialize();

  /// Dispatches a notification.
  Future<void> dispatch(NotificationPayload payload);
}
