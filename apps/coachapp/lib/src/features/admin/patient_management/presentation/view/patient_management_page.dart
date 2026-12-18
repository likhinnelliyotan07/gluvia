import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';
import 'package:patient_management/patient_management.dart';

import '../../../../../core/di/injection_container.dart';
import '../../../../../core/extensions/context_extensions.dart';
import '../widgets/patient_profile_tile.dart';

/// Page composing the shared patient_management feature for Gluvia Care.
class AdminPatientManagementPage extends StatelessWidget {
  /// Creates the page.
  const AdminPatientManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<PatientManagementCubit>()..load(),
      child: const _AdminPatientManagementPageView(),
    );
  }
}

class _AdminPatientManagementPageView extends StatelessWidget {
  const _AdminPatientManagementPageView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureAdminPatientManagementTitle)),
      body: BlocBuilder<PatientManagementCubit, PatientManagementState>(
        builder: (context, state) {
          return switch (state.status) {
            PatientManagementStatus.initial ||
            PatientManagementStatus.loading =>
              const GlLoader(),
            PatientManagementStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<PatientManagementCubit>().load(),
              ),
            PatientManagementStatus.success when state.items.isEmpty =>
              GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            PatientManagementStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => AdminPatientProfileTile(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
