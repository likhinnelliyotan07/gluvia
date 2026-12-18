import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';
import 'package:cgm/cgm.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../widgets/cgm_device_tile.dart';

/// Glucose (CGM) page composing the shared cgm feature.
class CgmPage extends StatelessWidget {
  /// Creates the page.
  const CgmPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<CgmCubit>()..load(),
      child: const _CgmPageView(),
    );
  }
}

class _CgmPageView extends StatelessWidget {
  const _CgmPageView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureCgmTitle)),
      body: BlocBuilder<CgmCubit, CgmState>(
        builder: (context, state) {
          final latest = state.readings.isEmpty ? null : state.readings.last;
          return switch (state.status) {
            CgmStatus.initial || CgmStatus.loading => const GlLoader(),
            CgmStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<CgmCubit>().load(),
              ),
            CgmStatus.success when state.devices.isEmpty && latest == null =>
              GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            CgmStatus.success => ListView(
                padding: const EdgeInsets.all(GlSpacing.lg),
                children: [
                  if (latest != null) ...[
                    GlucoseSummaryCard(
                      reading: latest,
                      unitLabel: l10n.glucoseUnitLabel,
                    ),
                    const SizedBox(height: GlSpacing.md),
                  ],
                  GlucoseChart(readings: state.readings),
                  for (final device in state.devices) ...[
                    const SizedBox(height: GlSpacing.md),
                    CgmDeviceTile(device: device),
                  ],
                ],
              ),
          };
        },
      ),
    );
  }
}
