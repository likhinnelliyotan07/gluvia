import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../../core/di/injection_container.dart';
import '../../../../../core/extensions/context_extensions.dart';
import '../view_model/health_goals_cubit.dart';
import '../view_model/health_goals_state.dart';
import '../widgets/health_goal_card.dart';

/// HealthGoals page for Gluvia Care.
class HealthGoalsPage extends StatelessWidget {
  /// Creates the page.
  const HealthGoalsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<HealthGoalsCubit>()..load(),
      child: const _HealthGoalsView(),
    );
  }
}

class _HealthGoalsView extends StatelessWidget {
  const _HealthGoalsView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureHealthCoachHealthGoalsTitle)),
      body: BlocBuilder<HealthGoalsCubit, HealthGoalsState>(
        builder: (context, state) {
          return switch (state.status) {
            HealthGoalsStatus.initial ||
            HealthGoalsStatus.loading =>
              const GlLoader(),
            HealthGoalsStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<HealthGoalsCubit>().load(),
              ),
            HealthGoalsStatus.success when state.items.isEmpty => GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            HealthGoalsStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => HealthGoalCard(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
