import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../../core/di/injection_container.dart';
import '../../../../../core/extensions/context_extensions.dart';
import '../view_model/coach_management_cubit.dart';
import '../view_model/coach_management_state.dart';
import '../widgets/managed_coach_card.dart';

/// CoachManagement page for Gluvia Care.
class CoachManagementPage extends StatelessWidget {
  /// Creates the page.
  const CoachManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<CoachManagementCubit>()..load(),
      child: const _CoachManagementView(),
    );
  }
}

class _CoachManagementView extends StatelessWidget {
  const _CoachManagementView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureAdminCoachManagementTitle)),
      body: BlocBuilder<CoachManagementCubit, CoachManagementState>(
        builder: (context, state) {
          return switch (state.status) {
            CoachManagementStatus.initial ||
            CoachManagementStatus.loading =>
              const GlLoader(),
            CoachManagementStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<CoachManagementCubit>().load(),
              ),
            CoachManagementStatus.success when state.items.isEmpty =>
              GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            CoachManagementStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => ManagedCoachCard(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
