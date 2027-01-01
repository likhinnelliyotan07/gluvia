import 'dart:typed_data';

import '../entities/onboarding_options.dart';
import '../entities/patient_onboarding_data.dart';

/// Contract for the onboarding repository.
abstract class OnboardingRepository {
  /// Loads the option catalogs (allergens, conditions, diet types).
  Future<OnboardingOptions> getOnboardingOptions();

  /// Uploads a profile photo and returns its public URL.
  Future<String> uploadAvatar({
    required Uint8List bytes,
    required String fileName,
  });

  /// Submits the collected onboarding [data].
  Future<void> submitOnboarding(PatientOnboardingData data);

  /// Returns `true` when the current patient has completed onboarding.
  Future<bool> isOnboardingCompleted();
}
