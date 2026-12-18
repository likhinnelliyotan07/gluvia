import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/onboarding_step.dart';
import '../../domain/repositories/onboarding_repository.dart';
import 'onboarding_state.dart';

/// View model for the onboarding feature.
class OnboardingCubit extends Cubit<OnboardingState> {
  /// Creates the cubit.
  OnboardingCubit({required OnboardingRepository repository})
      : _repository = repository,
        super(const OnboardingState());

  final OnboardingRepository _repository;

  /// Loads the available OnboardingSteps.
  Future<void> load() async {
    emit(state.copyWith(status: OnboardingStatus.loading));
    try {
      final items = await _repository.getOnboardingSteps();
      emit(state.copyWith(status: OnboardingStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: OnboardingStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// CompleteOnboardingStep.
  Future<void> completeOnboardingStep(OnboardingStep onboardingStep) async {
    // TODO(onboarding): emit progress states and reload after mutation.
    await _repository.completeOnboardingStep(onboardingStep);
  }
}
