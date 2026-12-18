import 'package:glcore/glcore.dart';

import '../entities/onboarding_step.dart';
import '../repositories/onboarding_repository.dart';

/// CompleteOnboardingStep use case for a single onboardingStep.
class CompleteOnboardingStep extends UseCase<void, OnboardingStep> {
  /// Creates the use case.
  CompleteOnboardingStep(this._repository);

  final OnboardingRepository _repository;

  @override
  Future<void> call(OnboardingStep params) =>
      _repository.completeOnboardingStep(params);
}
