import 'package:equatable/equatable.dart';

import '../../domain/entities/app_notification.dart';

/// View status for the notifications feature.
enum NotificationsStatus { initial, loading, success, failure }

/// View state for the notifications feature.
class NotificationsState extends Equatable {
  /// Creates the state.
  const NotificationsState({
    this.status = NotificationsStatus.initial,
    this.items = const <AppNotification>[],
    this.errorMessage,
  });

  /// Current status.
  final NotificationsStatus status;

  /// Loaded Notifications.
  final List<AppNotification> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  NotificationsState copyWith({
    NotificationsStatus? status,
    List<AppNotification>? items,
    String? errorMessage,
  }) =>
      NotificationsState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
