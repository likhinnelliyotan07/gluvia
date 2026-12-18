import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../../core/di/injection_container.dart';
import '../../../../../core/extensions/context_extensions.dart';
import '../view_model/care_plans_cubit.dart';
import '../view_model/care_plans_state.dart';
import '../widgets/care_plan_card.dart';

/// CarePlans page for Gluvia Care.
class CarePlansPage extends StatelessWidget {
  /// Creates the page.
  const CarePlansPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<CarePlansCubit>()..load(),
      child: const _CarePlansView(),
    );
  }
}

class _CarePlansView extends StatelessWidget {
  const _CarePlansView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureHealthCoachCarePlansTitle)),
      body: BlocBuilder<CarePlansCubit, CarePlansState>(
        builder: (context, state) {
          return switch (state.status) {
            CarePlansStatus.initial ||
            CarePlansStatus.loading =>
              const GlLoader(),
            CarePlansStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<CarePlansCubit>().load(),
              ),
            CarePlansStatus.success when state.items.isEmpty => GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            CarePlansStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => CarePlanCard(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
