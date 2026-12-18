import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../../core/di/injection_container.dart';
import '../../../../../core/extensions/context_extensions.dart';
import '../view_model/food_diary_cubit.dart';
import '../view_model/food_diary_state.dart';
import '../widgets/food_diary_entry_card.dart';

/// FoodDiary page for Gluvia Care.
class FoodDiaryPage extends StatelessWidget {
  /// Creates the page.
  const FoodDiaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<FoodDiaryCubit>()..load(),
      child: const _FoodDiaryView(),
    );
  }
}

class _FoodDiaryView extends StatelessWidget {
  const _FoodDiaryView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureDietCoachFoodDiaryTitle)),
      body: BlocBuilder<FoodDiaryCubit, FoodDiaryState>(
        builder: (context, state) {
          return switch (state.status) {
            FoodDiaryStatus.initial ||
            FoodDiaryStatus.loading =>
              const GlLoader(),
            FoodDiaryStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<FoodDiaryCubit>().load(),
              ),
            FoodDiaryStatus.success when state.items.isEmpty => GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            FoodDiaryStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => FoodDiaryEntryCard(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
