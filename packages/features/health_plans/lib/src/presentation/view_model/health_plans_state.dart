import 'package:equatable/equatable.dart';

import '../../domain/entities/health_plan.dart';

/// View status for the health_plans feature.
enum HealthPlansStatus { initial, loading, success, failure }

/// View state for the health_plans feature.
class HealthPlansState extends Equatable {
  /// Creates the state.
  const HealthPlansState({
    this.status = HealthPlansStatus.initial,
    this.items = const <HealthPlan>[],
    this.errorMessage,
  });

  /// Current status.
  final HealthPlansStatus status;

  /// Loaded HealthPlans.
  final List<HealthPlan> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  HealthPlansState copyWith({
    HealthPlansStatus? status,
    List<HealthPlan>? items,
    String? errorMessage,
  }) =>
      HealthPlansState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
