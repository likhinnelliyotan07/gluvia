import 'package:glcore/glcore.dart';

import '../entities/app_notification.dart';
import '../repositories/notifications_repository.dart';

/// Loads the list of Notifications.
class GetNotifications extends UseCase<List<AppNotification>, NoParams> {
  /// Creates the use case.
  GetNotifications(this._repository);

  final NotificationsRepository _repository;

  @override
  Future<List<AppNotification>> call(NoParams params) =>
      _repository.getNotifications();
}
