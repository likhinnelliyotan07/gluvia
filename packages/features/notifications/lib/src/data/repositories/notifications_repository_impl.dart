import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/app_notification.dart';
import '../../domain/repositories/notifications_repository.dart';
import '../datasources/notifications_local_datasource.dart';
import '../datasources/notifications_remote_datasource.dart';
import '../models/app_notification_model.dart';

/// Implementation of [NotificationsRepository].
class NotificationsRepositoryImpl implements NotificationsRepository {
  /// Creates the repository.
  NotificationsRepositoryImpl({
    required NotificationsRemoteDatasource remote,
    NotificationsLocalDatasource? local,
  })  : _remote = remote,
        _local = local;

  final NotificationsRemoteDatasource _remote;
  final NotificationsLocalDatasource? _local;

  @override
  Future<List<AppNotification>> getNotifications() async {
    try {
      final models = await _remote.fetchNotifications();
      await _local?.cacheNotifications(models);
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      final cached =
          await _local?.cachedNotifications() ?? const <AppNotificationModel>[];
      if (cached.isNotEmpty) {
        return cached.map((model) => model.toEntity()).toList();
      }
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> markNotificationRead(AppNotification appNotification) async {
    // TODO(data): optimistic local update and remote persistence.
    await _remote
        .markNotificationRead(AppNotificationModel.fromEntity(appNotification));
  }
}
