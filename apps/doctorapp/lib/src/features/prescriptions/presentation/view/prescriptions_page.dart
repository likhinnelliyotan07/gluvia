import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';
import 'package:prescriptions/prescriptions.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../widgets/prescription_tile.dart';

/// Page composing the shared prescriptions feature for Gluvia Clinical.
class PrescriptionsPage extends StatelessWidget {
  /// Creates the page.
  const PrescriptionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<PrescriptionsCubit>()..load(),
      child: const _PrescriptionsPageView(),
    );
  }
}

class _PrescriptionsPageView extends StatelessWidget {
  const _PrescriptionsPageView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featurePrescriptionsTitle)),
      body: BlocBuilder<PrescriptionsCubit, PrescriptionsState>(
        builder: (context, state) {
          return switch (state.status) {
            PrescriptionsStatus.initial ||
            PrescriptionsStatus.loading =>
              const GlLoader(),
            PrescriptionsStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<PrescriptionsCubit>().load(),
              ),
            PrescriptionsStatus.success when state.items.isEmpty =>
              GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            PrescriptionsStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => PrescriptionTile(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
