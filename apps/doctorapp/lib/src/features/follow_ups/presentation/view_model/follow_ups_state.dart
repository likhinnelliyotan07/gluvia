import 'package:equatable/equatable.dart';

import '../../domain/entities/follow_up_task.dart';

/// View status for the follow_ups feature.
enum FollowUpsStatus { initial, loading, success, failure }

/// View state for the follow_ups feature.
class FollowUpsState extends Equatable {
  /// Creates the state.
  const FollowUpsState({
    this.status = FollowUpsStatus.initial,
    this.items = const <FollowUpTask>[],
    this.errorMessage,
  });

  /// Current status.
  final FollowUpsStatus status;

  /// Loaded FollowUpTasks.
  final List<FollowUpTask> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  FollowUpsState copyWith({
    FollowUpsStatus? status,
    List<FollowUpTask>? items,
    String? errorMessage,
  }) =>
      FollowUpsState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
