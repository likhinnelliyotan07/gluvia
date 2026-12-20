import 'package:glcore/glcore.dart';

import '../entities/onboarding_options.dart';
import '../repositories/onboarding_repository.dart';

/// Loads the onboarding option catalogs.
class GetOnboardingOptions extends UseCase<OnboardingOptions, NoParams> {
  /// Creates the use case.
  GetOnboardingOptions(this._repository);

  final OnboardingRepository _repository;

  @override
  Future<OnboardingOptions> call(NoParams params) =>
      _repository.getOnboardingOptions();
}
