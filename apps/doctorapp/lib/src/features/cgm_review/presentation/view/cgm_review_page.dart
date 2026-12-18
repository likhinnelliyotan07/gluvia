import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../view_model/cgm_review_cubit.dart';
import '../view_model/cgm_review_state.dart';
import '../widgets/cgm_review_report_card.dart';

/// CgmReview page for Gluvia Clinical.
class CgmReviewPage extends StatelessWidget {
  /// Creates the page.
  const CgmReviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<CgmReviewCubit>()..load(),
      child: const _CgmReviewView(),
    );
  }
}

class _CgmReviewView extends StatelessWidget {
  const _CgmReviewView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureCgmReviewTitle)),
      body: BlocBuilder<CgmReviewCubit, CgmReviewState>(
        builder: (context, state) {
          return switch (state.status) {
            CgmReviewStatus.initial ||
            CgmReviewStatus.loading =>
              const GlLoader(),
            CgmReviewStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<CgmReviewCubit>().load(),
              ),
            CgmReviewStatus.success when state.items.isEmpty => GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            CgmReviewStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => CgmReviewReportCard(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
