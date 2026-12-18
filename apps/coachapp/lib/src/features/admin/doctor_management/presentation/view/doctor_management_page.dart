import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../../core/di/injection_container.dart';
import '../../../../../core/extensions/context_extensions.dart';
import '../view_model/doctor_management_cubit.dart';
import '../view_model/doctor_management_state.dart';
import '../widgets/managed_doctor_card.dart';

/// DoctorManagement page for Gluvia Care.
class DoctorManagementPage extends StatelessWidget {
  /// Creates the page.
  const DoctorManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<DoctorManagementCubit>()..load(),
      child: const _DoctorManagementView(),
    );
  }
}

class _DoctorManagementView extends StatelessWidget {
  const _DoctorManagementView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureAdminDoctorManagementTitle)),
      body: BlocBuilder<DoctorManagementCubit, DoctorManagementState>(
        builder: (context, state) {
          return switch (state.status) {
            DoctorManagementStatus.initial ||
            DoctorManagementStatus.loading =>
              const GlLoader(),
            DoctorManagementStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<DoctorManagementCubit>().load(),
              ),
            DoctorManagementStatus.success when state.items.isEmpty =>
              GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            DoctorManagementStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => ManagedDoctorCard(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
