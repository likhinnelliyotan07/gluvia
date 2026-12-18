import 'package:equatable/equatable.dart';

import '../../domain/entities/health_metric.dart';

/// View status for the health_tracking feature.
enum HealthTrackingStatus { initial, loading, success, failure }

/// View state for the health_tracking feature.
class HealthTrackingState extends Equatable {
  /// Creates the state.
  const HealthTrackingState({
    this.status = HealthTrackingStatus.initial,
    this.items = const <HealthMetric>[],
    this.errorMessage,
  });

  /// Current status.
  final HealthTrackingStatus status;

  /// Loaded HealthMetrics.
  final List<HealthMetric> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  HealthTrackingState copyWith({
    HealthTrackingStatus? status,
    List<HealthMetric>? items,
    String? errorMessage,
  }) =>
      HealthTrackingState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
