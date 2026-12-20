import '../entities/onboarding_options.dart';
import '../entities/patient_onboarding_data.dart';

/// Contract for the onboarding repository.
abstract class OnboardingRepository {
  /// Loads the option catalogs (allergens, conditions, diet types).
  Future<OnboardingOptions> getOnboardingOptions();

  /// Submits the collected onboarding [data].
  Future<void> submitOnboarding(PatientOnboardingData data);
}
