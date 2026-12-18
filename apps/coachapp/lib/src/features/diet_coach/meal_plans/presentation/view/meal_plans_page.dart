import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';
import 'package:meal_plans/meal_plans.dart';

import '../../../../../core/di/injection_container.dart';
import '../../../../../core/extensions/context_extensions.dart';
import '../widgets/meal_plan_tile.dart';

/// Page composing the shared meal_plans feature for Gluvia Care.
class DietCoachMealPlansPage extends StatelessWidget {
  /// Creates the page.
  const DietCoachMealPlansPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<MealPlansCubit>()..load(),
      child: const _DietCoachMealPlansPageView(),
    );
  }
}

class _DietCoachMealPlansPageView extends StatelessWidget {
  const _DietCoachMealPlansPageView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureDietCoachMealPlansTitle)),
      body: BlocBuilder<MealPlansCubit, MealPlansState>(
        builder: (context, state) {
          return switch (state.status) {
            MealPlansStatus.initial ||
            MealPlansStatus.loading =>
              const GlLoader(),
            MealPlansStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<MealPlansCubit>().load(),
              ),
            MealPlansStatus.success when state.items.isEmpty => GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            MealPlansStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => DietCoachMealPlanTile(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
