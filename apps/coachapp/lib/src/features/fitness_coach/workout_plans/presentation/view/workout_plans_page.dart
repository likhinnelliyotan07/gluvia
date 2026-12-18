import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';
import 'package:workout_plans/workout_plans.dart';

import '../../../../../core/di/injection_container.dart';
import '../../../../../core/extensions/context_extensions.dart';
import '../widgets/workout_plan_tile.dart';

/// Page composing the shared workout_plans feature for Gluvia Care.
class FitnessCoachWorkoutPlansPage extends StatelessWidget {
  /// Creates the page.
  const FitnessCoachWorkoutPlansPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<WorkoutPlansCubit>()..load(),
      child: const _FitnessCoachWorkoutPlansPageView(),
    );
  }
}

class _FitnessCoachWorkoutPlansPageView extends StatelessWidget {
  const _FitnessCoachWorkoutPlansPageView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureFitnessCoachWorkoutPlansTitle)),
      body: BlocBuilder<WorkoutPlansCubit, WorkoutPlansState>(
        builder: (context, state) {
          return switch (state.status) {
            WorkoutPlansStatus.initial ||
            WorkoutPlansStatus.loading =>
              const GlLoader(),
            WorkoutPlansStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<WorkoutPlansCubit>().load(),
              ),
            WorkoutPlansStatus.success when state.items.isEmpty => GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            WorkoutPlansStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => FitnessCoachWorkoutPlanTile(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
