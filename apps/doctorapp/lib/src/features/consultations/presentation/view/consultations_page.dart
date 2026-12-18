import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../view_model/consultations_cubit.dart';
import '../view_model/consultations_state.dart';
import '../widgets/consultation_record_card.dart';

/// Consultations page for Gluvia Clinical.
class ConsultationsPage extends StatelessWidget {
  /// Creates the page.
  const ConsultationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ConsultationsCubit>()..load(),
      child: const _ConsultationsView(),
    );
  }
}

class _ConsultationsView extends StatelessWidget {
  const _ConsultationsView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureConsultationsTitle)),
      body: BlocBuilder<ConsultationsCubit, ConsultationsState>(
        builder: (context, state) {
          return switch (state.status) {
            ConsultationsStatus.initial ||
            ConsultationsStatus.loading =>
              const GlLoader(),
            ConsultationsStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<ConsultationsCubit>().load(),
              ),
            ConsultationsStatus.success when state.items.isEmpty =>
              GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            ConsultationsStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => ConsultationRecordCard(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
