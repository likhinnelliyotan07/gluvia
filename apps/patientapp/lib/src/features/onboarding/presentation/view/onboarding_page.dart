import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glconstants/glconstants.dart';
import 'package:glui/glui.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../view_model/onboarding_cubit.dart';
import '../view_model/onboarding_state.dart';
import '../widgets/diet_preferences_step.dart';
import '../widgets/medical_info_step.dart';
import '../widgets/patient_details_step.dart';

/// Onboarding page for Gluvia Connect.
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
    final l10n = context.l10n;
    return BlocListener<OnboardingCubit, OnboardingState>(
      listener: (context, state) {
        if (state.isSubmitted) {
          context.go(RouteConstants.homePath);
        }
      },
      child: Scaffold(
        appBar: GlAppBar(title: Text(l10n.onboardingTitle)),
        body: SafeArea(
          child: BlocBuilder<OnboardingCubit, OnboardingState>(
            builder: (context, state) {
              return switch (state.status) {
                OnboardingStatus.initial ||
                OnboardingStatus.loading =>
                  const GlLoader(),
                OnboardingStatus.failure => GlErrorState(
                    message: state.errorMessage ?? l10n.commonErrorTitle,
                    retryLabel: l10n.commonRetry,
                    onRetry: () =>
                        context.read<OnboardingCubit>().loadOptions(),
                  ),
                _ => const _OnboardingFlow(),
              };
            },
          ),
        ),
      ),
    );
  }
}

class _OnboardingFlow extends StatelessWidget {
  const _OnboardingFlow();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnboardingCubit, OnboardingState>(
      buildWhen: (previous, current) =>
          previous.step != current.step || previous.status != current.status,
      builder: (context, state) {
        final submitting = state.status == OnboardingStatus.submitting;
        return AbsorbPointer(
          absorbing: submitting,
          child: Column(
            children: [
              _StepProgress(step: state.step),
              Expanded(
                child: IndexedStack(
                  index: state.step,
                  children: const [
                    PatientDetailsStep(),
                    MedicalInfoStep(),
                    DietPreferencesStep(),
                  ],
                ),
              ),
              _OnboardingControls(submitting: submitting),
            ],
          ),
        );
      },
    );
  }
}

class _StepProgress extends StatelessWidget {
  const _StepProgress({required this.step});

  final int step;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final titles = [
      l10n.onboardingStepPersonalTitle,
      l10n.onboardingStepMedicalTitle,
      l10n.onboardingStepDietTitle,
    ];
    return Padding(
      padding: const EdgeInsets.all(GlSpacing.lg),
      child: Row(
        children: [
          for (var i = 0; i < titles.length; i++)
            Expanded(
              child: _StepProgressItem(
                label: titles[i],
                active: i == step,
                completed: i < step,
              ),
            ),
        ],
      ),
    );
  }
}

class _StepProgressItem extends StatelessWidget {
  const _StepProgressItem({
    required this.label,
    required this.active,
    required this.completed,
  });

  final String label;
  final bool active;
  final bool completed;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final color = completed || active ? scheme.primary : scheme.outlineVariant;
    return Row(
      children: [
        Icon(
          completed ? Icons.check_circle : Icons.circle,
          size: GlSizes.iconSm,
          color: color,
        ),
        const SizedBox(width: GlSpacing.xs),
        Expanded(
          child: Text(
            label,
            style: textTheme.labelSmall?.copyWith(
              color: active ? scheme.onSurface : scheme.onSurfaceVariant,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _OnboardingControls extends StatelessWidget {
  const _OnboardingControls({required this.submitting});

  final bool submitting;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();
    return BlocBuilder<OnboardingCubit, OnboardingState>(
      buildWhen: (previous, current) =>
          previous.isFirstStep != current.isFirstStep ||
          previous.isLastStep != current.isLastStep ||
          previous.validationIssue != current.validationIssue ||
          previous.errorMessage != current.errorMessage,
      builder: (context, state) {
        final l10n = context.l10n;
        return Padding(
          padding: const EdgeInsets.all(GlSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _OnboardingMessage(state: state),
              Row(
                children: [
                  if (!state.isFirstStep) ...[
                    Expanded(
                      child: GlOutlinedButton(
                        label: l10n.onboardingBack,
                        onPressed: cubit.previousStep,
                      ),
                    ),
                    const SizedBox(width: GlSpacing.md),
                  ],
                  Expanded(
                    child: GlButton(
                      label: state.isLastStep
                          ? l10n.onboardingSubmit
                          : l10n.onboardingNext,
                      isLoading: submitting,
                      onPressed:
                          state.isLastStep ? cubit.submit : cubit.nextStep,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _OnboardingMessage extends StatelessWidget {
  const _OnboardingMessage({required this.state});

  final OnboardingState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final String? message;
    if (state.validationIssue != null) {
      message = switch (state.validationIssue!) {
        OnboardingValidationIssue.invalidDate => l10n.onboardingInvalidDate,
        OnboardingValidationIssue.invalidHeight => l10n.onboardingInvalidHeight,
        OnboardingValidationIssue.invalidWeight => l10n.onboardingInvalidWeight,
      };
    } else if (state.errorMessage != null) {
      message = state.errorMessage;
    } else {
      message = null;
    }
    if (message == null) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: GlSpacing.md),
      child: Text(
        message,
        style: textTheme.bodySmall?.copyWith(color: scheme.error),
        textAlign: TextAlign.center,
      ),
    );
  }
}
