import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../view_model/dashboard_cubit.dart';
import '../view_model/dashboard_state.dart';
import '../widgets/dashboard_metric_card.dart';
import '../../../../shell/dashboard/dashboard_shell.dart';
import '../../../../shell/widgets/section_grid.dart';

/// Dashboard page for Gluvia Clinical.
class DashboardPage extends StatelessWidget {
  /// Creates the page.
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<DashboardCubit>()..load(),
      child: const _DashboardView(),
    );
  }
}

class _DashboardView extends StatelessWidget {
  const _DashboardView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureDashboardTitle)),
      body: BlocBuilder<DashboardCubit, DashboardState>(
        builder: (context, state) {
          return switch (state.status) {
            DashboardStatus.initial ||
            DashboardStatus.loading =>
              const GlLoader(),
            DashboardStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<DashboardCubit>().load(),
              ),
            DashboardStatus.success when state.items.isEmpty => GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            DashboardStatus.success => DashboardShell(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(GlSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        l10n.dashboardGreeting(l10n.appName),
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: GlSpacing.lg),
                      SectionGrid(
                        children: [
                          for (final item in state.items)
                            DashboardMetricCard(item: item),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
          };
        },
      ),
    );
  }
}
