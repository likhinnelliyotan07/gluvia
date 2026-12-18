import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';
import 'package:clinical_records/clinical_records.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../widgets/clinical_record_tile.dart';

/// Page composing the shared clinical_records feature for Gluvia Clinical.
class ClinicalRecordsPage extends StatelessWidget {
  /// Creates the page.
  const ClinicalRecordsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ClinicalRecordsCubit>()..load(),
      child: const _ClinicalRecordsPageView(),
    );
  }
}

class _ClinicalRecordsPageView extends StatelessWidget {
  const _ClinicalRecordsPageView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureClinicalRecordsTitle)),
      body: BlocBuilder<ClinicalRecordsCubit, ClinicalRecordsState>(
        builder: (context, state) {
          return switch (state.status) {
            ClinicalRecordsStatus.initial ||
            ClinicalRecordsStatus.loading =>
              const GlLoader(),
            ClinicalRecordsStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<ClinicalRecordsCubit>().load(),
              ),
            ClinicalRecordsStatus.success when state.items.isEmpty =>
              GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            ClinicalRecordsStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => ClinicalRecordTile(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
