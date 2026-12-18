import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/app_notification.dart';
import '../../domain/repositories/notifications_repository.dart';
import 'notifications_state.dart';

/// View model for the notifications feature.
///
/// Kept intentionally small: loading and mutating through the repository.
class NotificationsCubit extends Cubit<NotificationsState> {
  /// Creates the cubit.
  NotificationsCubit({required NotificationsRepository repository})
      : _repository = repository,
        super(const NotificationsState());

  final NotificationsRepository _repository;

  /// Loads the available Notifications.
  Future<void> load() async {
    emit(state.copyWith(status: NotificationsStatus.loading));
    try {
      final items = await _repository.getNotifications();
      emit(state.copyWith(status: NotificationsStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: NotificationsStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// MarkNotificationRead.
  Future<void> markNotificationRead(AppNotification appNotification) async {
    // TODO(notifications): emit progress states and reload after mutation.
    await _repository.markNotificationRead(appNotification);
  }
}
