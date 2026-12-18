import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../../core/di/injection_container.dart';
import '../../../../../core/extensions/context_extensions.dart';
import '../view_model/food_catalogue_cubit.dart';
import '../view_model/food_catalogue_state.dart';
import '../widgets/food_catalog_item_card.dart';

/// FoodCatalogue page for Gluvia Care.
class FoodCataloguePage extends StatelessWidget {
  /// Creates the page.
  const FoodCataloguePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<FoodCatalogueCubit>()..load(),
      child: const _FoodCatalogueView(),
    );
  }
}

class _FoodCatalogueView extends StatelessWidget {
  const _FoodCatalogueView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureDietCoachFoodCatalogueTitle)),
      body: BlocBuilder<FoodCatalogueCubit, FoodCatalogueState>(
        builder: (context, state) {
          return switch (state.status) {
            FoodCatalogueStatus.initial ||
            FoodCatalogueStatus.loading =>
              const GlLoader(),
            FoodCatalogueStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<FoodCatalogueCubit>().load(),
              ),
            FoodCatalogueStatus.success when state.items.isEmpty =>
              GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            FoodCatalogueStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => FoodCatalogItemCard(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
