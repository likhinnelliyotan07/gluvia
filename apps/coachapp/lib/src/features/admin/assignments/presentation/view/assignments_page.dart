import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../../core/di/injection_container.dart';
import '../../../../../core/extensions/context_extensions.dart';
import '../view_model/assignments_cubit.dart';
import '../view_model/assignments_state.dart';
import '../widgets/assignment_record_card.dart';

/// Assignments page for Gluvia Care.
class AssignmentsPage extends StatelessWidget {
  /// Creates the page.
  const AssignmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AssignmentsCubit>()..load(),
      child: const _AssignmentsView(),
    );
  }
}

class _AssignmentsView extends StatelessWidget {
  const _AssignmentsView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureAdminAssignmentsTitle)),
      body: BlocBuilder<AssignmentsCubit, AssignmentsState>(
        builder: (context, state) {
          return switch (state.status) {
            AssignmentsStatus.initial ||
            AssignmentsStatus.loading =>
              const GlLoader(),
            AssignmentsStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<AssignmentsCubit>().load(),
              ),
            AssignmentsStatus.success when state.items.isEmpty => GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            AssignmentsStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => AssignmentRecordCard(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
