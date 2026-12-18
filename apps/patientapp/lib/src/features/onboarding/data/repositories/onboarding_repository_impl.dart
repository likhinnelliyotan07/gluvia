import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/onboarding_step.dart';
import '../../domain/repositories/onboarding_repository.dart';
import '../datasources/onboarding_remote_datasource.dart';

/// Implementation of [OnboardingRepository].
class OnboardingRepositoryImpl implements OnboardingRepository {
  /// Creates the repository.
  OnboardingRepositoryImpl({required OnboardingRemoteDatasource remote})
      : _remote = remote;

  final OnboardingRemoteDatasource _remote;

  @override
  Future<List<OnboardingStep>> getOnboardingSteps() async {
    try {
      final models = await _remote.fetchOnboardingSteps();
      return models.map((model) => model.toEntity()).toList();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> completeOnboardingStep(OnboardingStep onboardingStep) async {
    // TODO(data): persist through the remote backend.
  }
}
