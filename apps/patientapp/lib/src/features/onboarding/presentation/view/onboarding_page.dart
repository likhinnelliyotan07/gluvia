import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glconstants/glconstants.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/routing/onboarding_status_controller.dart';
import '../view_model/onboarding_cubit.dart';
import '../view_model/onboarding_state.dart';
import '../widgets/emergency_contact_step.dart';
import '../widgets/medical_info_step.dart';
import '../widgets/onboarding_chrome.dart';
import '../widgets/patient_details_step.dart';

/// 3-step Patient Onboarding page for Gluvia Connect.
class OnboardingPage extends StatelessWidget {
  /// Creates the page.
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<OnboardingCubit>()..loadOptions(),
      child: const _OnboardingView(),
    );
  }
}

class _OnboardingView extends StatelessWidget {
  const _OnboardingView();

  @override
  Widget build(BuildContext context) {
    final l10n = GlJsonLocalizations.of(context);
    final dims = GlDimensions.of(context);

    return BlocConsumer<OnboardingCubit, OnboardingState>(
      listener: (context, state) {
        if (state.isSubmitted) {
          getIt<OnboardingStatusController>().markCompleted();
          context.go(RouteConstants.homePath);
        }
      },
      builder: (context, state) {
        final cubit = context.read<OnboardingCubit>();
        return GlAuthShell(
          child: Column(
            children: [
              OnboardingTopBar(
                onBack: () => state.isFirstStep
                    ? context.go(RouteConstants.homePath)
                    : cubit.previousStep(),
                onSkip: state.isFirstStep
                    ? () {
                        getIt<OnboardingStatusController>().markCompleted();
                        context.go(RouteConstants.homePath);
                      }
                    : null,
                skipLabel: l10n.translate('onboardingSkip'),
              ),
              SizedBox(height: dims.spacingSm),
              if (state.errorMessage != null &&
                  state.status != OnboardingStatus.failure)
                Padding(
                  padding: EdgeInsets.only(bottom: dims.spacingSm),
                  child: Text(
                    state.errorMessage!,
                    style:
                        TextStyle(color: Theme.of(context).colorScheme.error),
                  ),
                ),
              if (state.status == OnboardingStatus.loading)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 48),
                  child: GlLoader(),
                )
              else
                switch (state.step) {
                  0 => PatientDetailsStep(onNext: cubit.nextStep),
                  1 => MedicalInfoStep(
                      onNext: cubit.nextStep,
                      onBack: cubit.previousStep,
                    ),
                  _ => EmergencyContactStep(
                      onComplete: cubit.submit,
                      onBack: cubit.previousStep,
                    ),
                },
            ],
          ),
        );
      },
    );
  }
}
