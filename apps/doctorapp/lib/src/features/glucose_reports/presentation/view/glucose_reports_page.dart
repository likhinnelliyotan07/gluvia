import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';
import 'package:reports/reports.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../widgets/health_report_tile.dart';

/// Page composing the shared reports feature for Gluvia Clinical.
class GlucoseReportsPage extends StatelessWidget {
  /// Creates the page.
  const GlucoseReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ReportsCubit>()..load(),
      child: const _GlucoseReportsPageView(),
    );
  }
}

class _GlucoseReportsPageView extends StatelessWidget {
  const _GlucoseReportsPageView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureGlucoseReportsTitle)),
      body: BlocBuilder<ReportsCubit, ReportsState>(
        builder: (context, state) {
          return switch (state.status) {
            ReportsStatus.initial || ReportsStatus.loading => const GlLoader(),
            ReportsStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<ReportsCubit>().load(),
              ),
            ReportsStatus.success when state.items.isEmpty => GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            ReportsStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => HealthReportTile(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
