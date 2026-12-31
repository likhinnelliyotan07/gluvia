import 'package:equatable/equatable.dart';

import '../../domain/entities/dashboard_metric.dart';
import '../../domain/entities/patient_home_summary.dart';

/// View status for the dashboard feature.
enum DashboardStatus { initial, loading, success, failure }

/// View state for the patient home / dashboard feature.
class DashboardState extends Equatable {
  /// Creates the state.
  const DashboardState({
    this.status = DashboardStatus.initial,
    this.items = const <DashboardMetric>[],
    this.summary,
    this.isMutating = false,
    this.errorMessage,
  });

  /// Current status.
  final DashboardStatus status;

  /// Legacy metrics list.
  final List<DashboardMetric> items;

  /// Exact patient home summary from Supabase.
  final PatientHomeSummary? summary;

  /// Whether a diet/weight/glucose mutation is in flight.
  final bool isMutating;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  DashboardState copyWith({
    DashboardStatus? status,
    List<DashboardMetric>? items,
    PatientHomeSummary? summary,
    bool? isMutating,
    String? errorMessage,
  }) =>
      DashboardState(
        status: status ?? this.status,
        items: items ?? this.items,
        summary: summary ?? this.summary,
        isMutating: isMutating ?? this.isMutating,
        errorMessage: errorMessage,
      );

  @override
  List<Object?> get props => [
        status,
        items,
        summary,
        isMutating,
        errorMessage,
      ];
}
