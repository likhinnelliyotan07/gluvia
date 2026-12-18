import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../../core/di/injection_container.dart';
import '../../../../../core/extensions/context_extensions.dart';
import '../view_model/activity_tracking_cubit.dart';
import '../view_model/activity_tracking_state.dart';
import '../widgets/activity_summary_card.dart';

/// ActivityTracking page for Gluvia Care.
class ActivityTrackingPage extends StatelessWidget {
  /// Creates the page.
  const ActivityTrackingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ActivityTrackingCubit>()..load(),
      child: const _ActivityTrackingView(),
    );
  }
}

class _ActivityTrackingView extends StatelessWidget {
  const _ActivityTrackingView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar:
          GlAppBar(title: Text(l10n.featureFitnessCoachActivityTrackingTitle)),
      body: BlocBuilder<ActivityTrackingCubit, ActivityTrackingState>(
        builder: (context, state) {
          return switch (state.status) {
            ActivityTrackingStatus.initial ||
            ActivityTrackingStatus.loading =>
              const GlLoader(),
            ActivityTrackingStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<ActivityTrackingCubit>().load(),
              ),
            ActivityTrackingStatus.success when state.items.isEmpty =>
              GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            ActivityTrackingStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => ActivitySummaryCard(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
