import 'package:glcore/glcore.dart';

import '../entities/app_notification.dart';
import '../repositories/notifications_repository.dart';

/// MarkNotificationRead.
class MarkNotificationRead extends UseCase<void, AppNotification> {
  /// Creates the use case.
  MarkNotificationRead(this._repository);

  final NotificationsRepository _repository;

  @override
  Future<void> call(AppNotification params) =>
      _repository.markNotificationRead(params);
}
