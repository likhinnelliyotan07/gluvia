import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../view_model/patients_cubit.dart';
import '../view_model/patients_state.dart';
import '../widgets/patient_summary_card.dart';

/// Patients page for Gluvia Clinical.
class PatientsPage extends StatelessWidget {
  /// Creates the page.
  const PatientsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<PatientsCubit>()..load(),
      child: const _PatientsView(),
    );
  }
}

class _PatientsView extends StatelessWidget {
  const _PatientsView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featurePatientsTitle)),
      body: BlocBuilder<PatientsCubit, PatientsState>(
        builder: (context, state) {
          return switch (state.status) {
            PatientsStatus.initial ||
            PatientsStatus.loading =>
              const GlLoader(),
            PatientsStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<PatientsCubit>().load(),
              ),
            PatientsStatus.success when state.items.isEmpty => GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            PatientsStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => PatientSummaryCard(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
