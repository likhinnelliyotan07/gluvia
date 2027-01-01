import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../view_model/health_tracking_cubit.dart';
import '../view_model/health_tracking_state.dart';
import '../widgets/activity_tracking_card.dart';
import '../widgets/water_tracking_card.dart';
import '../widgets/weight_tracking_card.dart';

/// Tracking page for weight, water intake and activity.
class HealthTrackingPage extends StatelessWidget {
  /// Creates the page.
  const HealthTrackingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<HealthTrackingCubit>()..load(),
      child: const _HealthTrackingPageView(),
    );
  }
}

class _HealthTrackingPageView extends StatelessWidget {
  const _HealthTrackingPageView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureHealthTrackingTitle)),
      body: BlocBuilder<HealthTrackingCubit, HealthTrackingState>(
        builder: (context, state) {
          return switch (state.status) {
            HealthTrackingStatus.initial ||
            HealthTrackingStatus.loading =>
              const GlLoader(),
            HealthTrackingStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<HealthTrackingCubit>().load(),
              ),
            _ => RefreshIndicator(
                onRefresh: context.read<HealthTrackingCubit>().load,
                child: ListView(
                  padding: const EdgeInsets.all(GlSpacing.lg),
                  children: [
                    WaterTrackingCard(state: state),
                    const SizedBox(height: GlSpacing.md),
                    WeightTrackingCard(state: state),
                    const SizedBox(height: GlSpacing.md),
                    ActivityTrackingCard(state: state),
                    if (state.errorMessage != null) ...[
                      const SizedBox(height: GlSpacing.md),
                      Text(
                        state.errorMessage!,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context).colorScheme.error,
                            ),
                      ),
                    ],
                  ],
                ),
              ),
          };
        },
      ),
    );
  }
}
