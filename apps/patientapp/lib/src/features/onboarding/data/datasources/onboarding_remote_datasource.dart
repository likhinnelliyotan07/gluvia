import '../models/onboarding_step_model.dart';

/// Remote data source contract for the onboarding feature.
abstract class OnboardingRemoteDatasource {
  /// Fetches the remote list of OnboardingSteps.
  Future<List<OnboardingStepModel>> fetchOnboardingSteps();
}

/// Dummy implementation until the Supabase integration is wired.
///
/// TODO(data): route through package:supabase_integration; never call
/// Supabase directly from features.
class OnboardingRemoteDatasourceImpl implements OnboardingRemoteDatasource {
  /// Creates the datasource.
  const OnboardingRemoteDatasourceImpl();

  @override
  Future<List<OnboardingStepModel>> fetchOnboardingSteps() async {
    // TODO(data): fetch from the remote backend.
    return const <OnboardingStepModel>[];
  }
}
