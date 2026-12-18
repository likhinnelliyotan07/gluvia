import 'package:equatable/equatable.dart';

import '../../domain/entities/dashboard_metric.dart';

/// View status for the dashboard feature.
enum DashboardStatus { initial, loading, success, failure }

/// View state for the dashboard feature.
class DashboardState extends Equatable {
  /// Creates the state.
  const DashboardState({
    this.status = DashboardStatus.initial,
    this.items = const <DashboardMetric>[],
    this.errorMessage,
  });

  /// Current status.
  final DashboardStatus status;

  /// Loaded DashboardMetrics.
  final List<DashboardMetric> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  DashboardState copyWith({
    DashboardStatus? status,
    List<DashboardMetric>? items,
    String? errorMessage,
  }) =>
      DashboardState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
