import 'package:equatable/equatable.dart';

import '../../domain/entities/managed_coach.dart';

/// View status for the coach_management feature.
enum CoachManagementStatus { initial, loading, success, failure }

/// View state for the coach_management feature.
class CoachManagementState extends Equatable {
  /// Creates the state.
  const CoachManagementState({
    this.status = CoachManagementStatus.initial,
    this.items = const <ManagedCoach>[],
    this.errorMessage,
  });

  /// Current status.
  final CoachManagementStatus status;

  /// Loaded ManagedCoaches.
  final List<ManagedCoach> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  CoachManagementState copyWith({
    CoachManagementStatus? status,
    List<ManagedCoach>? items,
    String? errorMessage,
  }) =>
      CoachManagementState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
