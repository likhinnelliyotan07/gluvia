import '../contracts/notification_dispatcher.dart';
import '../entities/notification_payload.dart';

/// Placeholder dispatcher.
///
/// TODO(notifications): wire to FCM/APNs through a real backend.
class DummyNotificationDispatcher implements NotificationDispatcher {
  /// Creates the dispatcher.
  const DummyNotificationDispatcher();

  @override
  Future<void> initialize() async {}

  @override
  Future<void> requestPermissions() async {}

  @override
  Future<void> dispatch(NotificationPayload payload) async {
    // TODO(notifications): forward to the platform push service.
  }
}
