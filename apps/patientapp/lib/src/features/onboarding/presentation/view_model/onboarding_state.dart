import 'package:equatable/equatable.dart';

import '../../domain/entities/onboarding_step.dart';

/// View status for the onboarding feature.
enum OnboardingStatus { initial, loading, success, failure }

/// View state for the onboarding feature.
class OnboardingState extends Equatable {
  /// Creates the state.
  const OnboardingState({
    this.status = OnboardingStatus.initial,
    this.items = const <OnboardingStep>[],
    this.errorMessage,
  });

  /// Current status.
  final OnboardingStatus status;

  /// Loaded OnboardingSteps.
  final List<OnboardingStep> items;

  /// Failure details, when the last action failed.
  final String? errorMessage;

  /// Returns a copy with the provided fields replaced.
  OnboardingState copyWith({
    OnboardingStatus? status,
    List<OnboardingStep>? items,
    String? errorMessage,
  }) =>
      OnboardingState(
        status: status ?? this.status,
        items: items ?? this.items,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, items, errorMessage];
}
