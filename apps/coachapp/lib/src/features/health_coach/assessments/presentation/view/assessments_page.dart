import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../../core/di/injection_container.dart';
import '../../../../../core/extensions/context_extensions.dart';
import '../view_model/assessments_cubit.dart';
import '../view_model/assessments_state.dart';
import '../widgets/assessment_record_card.dart';

/// Assessments page for Gluvia Care.
class AssessmentsPage extends StatelessWidget {
  /// Creates the page.
  const AssessmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AssessmentsCubit>()..load(),
      child: const _AssessmentsView(),
    );
  }
}

class _AssessmentsView extends StatelessWidget {
  const _AssessmentsView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureHealthCoachAssessmentsTitle)),
      body: BlocBuilder<AssessmentsCubit, AssessmentsState>(
        builder: (context, state) {
          return switch (state.status) {
            AssessmentsStatus.initial ||
            AssessmentsStatus.loading =>
              const GlLoader(),
            AssessmentsStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<AssessmentsCubit>().load(),
              ),
            AssessmentsStatus.success when state.items.isEmpty => GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            AssessmentsStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => AssessmentRecordCard(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
