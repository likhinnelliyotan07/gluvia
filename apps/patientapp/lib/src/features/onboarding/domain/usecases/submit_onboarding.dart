import 'package:glcore/glcore.dart';

import '../entities/patient_onboarding_data.dart';
import '../repositories/onboarding_repository.dart';

/// Submits the patient onboarding data.
class SubmitOnboarding extends UseCase<void, PatientOnboardingData> {
  /// Creates the use case.
  SubmitOnboarding(this._repository);

  final OnboardingRepository _repository;

  @override
  Future<void> call(PatientOnboardingData params) =>
      _repository.submitOnboarding(params);
}
