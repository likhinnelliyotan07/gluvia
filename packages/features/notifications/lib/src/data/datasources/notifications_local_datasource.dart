import '../models/app_notification_model.dart';

/// Local cache contract for the notifications feature.
abstract class NotificationsLocalDatasource {
  /// Reads cached Notifications.
  Future<List<AppNotificationModel>> cachedNotifications();

  /// Caches a list of Notifications.
  Future<void> cacheNotifications(List<AppNotificationModel> models);
}

/// In-memory placeholder cache.
///
/// TODO(data): back this with the glstorage local storage service.
class NotificationsLocalDatasourceImpl implements NotificationsLocalDatasource {
  final Map<String, AppNotificationModel> _cache =
      <String, AppNotificationModel>{};

  @override
  Future<List<AppNotificationModel>> cachedNotifications() async =>
      _cache.values.toList(growable: false);

  @override
  Future<void> cacheNotifications(List<AppNotificationModel> models) async {
    _cache
      ..clear()
      ..addEntries(models.map((model) => MapEntry(model.id, model)));
  }
}
