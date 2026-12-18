import 'package:equatable/equatable.dart';

import '../../domain/entities/activity_summary.dart';

/// View status for the activity_tracking feature.
enum ActivityTrackingStatus { initial, loading, success, failure }

/// View state for the activity_tracking feature.
class ActivityTrackingState extends Equatable {
  /// Creates the state.
  const ActivityTrackingState({
    this.status = ActivityTrackingStatus.initial,
    this.items = const <ActivitySummary>[],
    this.errorMessage,
  });

  /// Current status.
  final ActivityTrackingStatus status;

  /// Loaded ActivitySummaries.
  final List<ActivitySummary> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  ActivityTrackingState copyWith({
    ActivityTrackingStatus? status,
    List<ActivitySummary>? items,
    String? errorMessage,
  }) =>
      ActivityTrackingState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
