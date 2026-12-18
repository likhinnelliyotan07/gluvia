import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';
import 'package:health_tracking/health_tracking.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../widgets/health_metric_tile.dart';

/// Page composing the shared health_tracking feature for Gluvia Connect.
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
            HealthTrackingStatus.success when state.items.isEmpty =>
              GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            HealthTrackingStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => HealthMetricTile(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
