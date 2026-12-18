import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../view_model/cgm_cubit.dart';
import '../view_model/cgm_state.dart';
import '../widgets/device_status_card.dart';
import '../widgets/glucose_summary_card.dart';

/// Reference dashboard page for the CGM feature.
///
/// Applications own their screens; all user-facing strings are injected.
class CgmDashboardPage extends StatelessWidget {
  /// Creates the page.
  const CgmDashboardPage({
    super.key,
    required this.cubit,
    required this.title,
    required this.unitLabel,
    required this.emptyTitle,
    required this.emptyMessage,
    required this.retryLabel,
  });

  /// The feature view model.
  final CgmCubit cubit;

  /// Localized page title.
  final String title;

  /// Localized glucose unit label (e.g. mg/dL).
  final String unitLabel;

  /// Localized empty state title.
  final String emptyTitle;

  /// Localized empty state message.
  final String emptyMessage;

  /// Localized retry label.
  final String retryLabel;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: cubit,
      child: Scaffold(
        appBar: GlAppBar(title: Text(title)),
        body: BlocBuilder<CgmCubit, CgmState>(
          builder: (context, state) {
            return switch (state.status) {
              CgmStatus.initial || CgmStatus.loading => const GlLoader(),
              CgmStatus.failure => GlErrorState(
                  message: state.errorMessage ?? emptyMessage,
                  retryLabel: retryLabel,
                  onRetry: () => context.read<CgmCubit>().load(),
                ),
              CgmStatus.success => _CgmContent(
                  unitLabel: unitLabel,
                  emptyTitle: emptyTitle,
                  emptyMessage: emptyMessage,
                ),
            };
          },
        ),
      ),
    );
  }
}

class _CgmContent extends StatelessWidget {
  const _CgmContent({
    required this.unitLabel,
    required this.emptyTitle,
    required this.emptyMessage,
  });

  final String unitLabel;
  final String emptyTitle;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<CgmCubit>().state;
    final latest = state.readings.isEmpty ? null : state.readings.last;
    if (state.devices.isEmpty && latest == null) {
      return GlEmptyState(title: emptyTitle, message: emptyMessage);
    }
    return ListView(
      padding: const EdgeInsets.all(GlSpacing.lg),
      children: [
        if (latest != null)
          GlucoseSummaryCard(reading: latest, unitLabel: unitLabel),
        for (final device in state.devices) ...[
          const SizedBox(height: GlSpacing.md),
          DeviceStatusCard(device: device),
        ],
      ],
    );
  }
}
