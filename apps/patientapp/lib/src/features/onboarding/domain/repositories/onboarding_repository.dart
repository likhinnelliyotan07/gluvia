import '../entities/onboarding_step.dart';

/// Contract for the onboarding repository.
abstract class OnboardingRepository {
  /// Loads the available OnboardingSteps.
  Future<List<OnboardingStep>> getOnboardingSteps();

  /// CompleteOnboardingStep.
  Future<void> completeOnboardingStep(OnboardingStep onboardingStep);
}
