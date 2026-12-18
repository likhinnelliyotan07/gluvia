import '../models/app_notification_model.dart';

/// Remote data source contract for the notifications feature.
abstract class NotificationsRemoteDatasource {
  /// Fetches the remote list of Notifications.
  Future<List<AppNotificationModel>> fetchNotifications();

  /// MarkNotificationRead remotely.
  Future<void> markNotificationRead(AppNotificationModel model);
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class NotificationsRemoteDatasourceImpl
    implements NotificationsRemoteDatasource {
  /// Creates the datasource.
  const NotificationsRemoteDatasourceImpl();

  @override
  Future<List<AppNotificationModel>> fetchNotifications() async {
    // TODO(data): fetch from the remote backend.
    return const <AppNotificationModel>[];
  }

  @override
  Future<void> markNotificationRead(AppNotificationModel model) async {
    // TODO(data): persist to the remote backend.
  }
}
