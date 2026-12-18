import 'package:glcore/glcore.dart';

import '../entities/onboarding_step.dart';
import '../repositories/onboarding_repository.dart';

/// Loads the list of OnboardingSteps.
class GetOnboardingSteps extends UseCase<List<OnboardingStep>, NoParams> {
  /// Creates the use case.
  GetOnboardingSteps(this._repository);

  final OnboardingRepository _repository;

  @override
  Future<List<OnboardingStep>> call(NoParams params) =>
      _repository.getOnboardingSteps();
}
