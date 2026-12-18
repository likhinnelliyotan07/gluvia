import 'package:equatable/equatable.dart';

import '../../domain/entities/care_plan.dart';

/// View status for the care_plans feature.
enum CarePlansStatus { initial, loading, success, failure }

/// View state for the care_plans feature.
class CarePlansState extends Equatable {
  /// Creates the state.
  const CarePlansState({
    this.status = CarePlansStatus.initial,
    this.items = const <CarePlan>[],
    this.errorMessage,
  });

  /// Current status.
  final CarePlansStatus status;

  /// Loaded CarePlans.
  final List<CarePlan> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  CarePlansState copyWith({
    CarePlansStatus? status,
    List<CarePlan>? items,
    String? errorMessage,
  }) =>
      CarePlansState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
