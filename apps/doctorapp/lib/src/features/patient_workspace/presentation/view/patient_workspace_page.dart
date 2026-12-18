import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../view_model/patient_workspace_cubit.dart';
import '../view_model/patient_workspace_state.dart';
import '../widgets/patient_workspace_card.dart';

/// PatientWorkspace page for Gluvia Clinical.
class PatientWorkspacePage extends StatelessWidget {
  /// Creates the page.
  const PatientWorkspacePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<PatientWorkspaceCubit>()..load(),
      child: const _PatientWorkspaceView(),
    );
  }
}

class _PatientWorkspaceView extends StatelessWidget {
  const _PatientWorkspaceView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featurePatientWorkspaceTitle)),
      body: BlocBuilder<PatientWorkspaceCubit, PatientWorkspaceState>(
        builder: (context, state) {
          return switch (state.status) {
            PatientWorkspaceStatus.initial ||
            PatientWorkspaceStatus.loading =>
              const GlLoader(),
            PatientWorkspaceStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<PatientWorkspaceCubit>().load(),
              ),
            PatientWorkspaceStatus.success when state.items.isEmpty =>
              GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            PatientWorkspaceStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => PatientWorkspaceCard(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
