import 'package:equatable/equatable.dart';

import '../../domain/entities/daily_metric.dart';

/// View status for the health tracking feature.
enum HealthTrackingStatus { initial, loading, saving, success, failure }

/// View state for the health tracking feature.
class HealthTrackingState extends Equatable {
  /// Creates the state.
  const HealthTrackingState({
    this.status = HealthTrackingStatus.initial,
    this.snapshot = const DailyMetricsSnapshot(),
    this.savingType,
    this.errorMessage,
  });

  /// Current status.
  final HealthTrackingStatus status;

  /// Recently loaded metrics.
  final DailyMetricsSnapshot snapshot;

  /// Metric type currently being saved.
  final MetricType? savingType;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Daily water goal in milliliters.
  static const double waterGoalMl = 2000;

  /// Milliliters per glass.
  static const double mlPerGlass = 250;

  /// Returns a copy with the provided fields replaced.
  HealthTrackingState copyWith({
    HealthTrackingStatus? status,
    DailyMetricsSnapshot? snapshot,
    MetricType? savingType,
    String? errorMessage,
  }) =>
      HealthTrackingState(
        status: status ?? this.status,
        snapshot: snapshot ?? this.snapshot,
        savingType: savingType,
        errorMessage: errorMessage,
      );

  @override
  List<Object?> get props => [status, snapshot, savingType, errorMessage];
}
