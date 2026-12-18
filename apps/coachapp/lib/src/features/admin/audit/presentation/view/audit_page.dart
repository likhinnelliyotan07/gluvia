import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../../core/di/injection_container.dart';
import '../../../../../core/extensions/context_extensions.dart';
import '../view_model/audit_cubit.dart';
import '../view_model/audit_state.dart';
import '../widgets/audit_event_card.dart';

/// Audit page for Gluvia Care.
class AuditPage extends StatelessWidget {
  /// Creates the page.
  const AuditPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AuditCubit>()..load(),
      child: const _AuditView(),
    );
  }
}

class _AuditView extends StatelessWidget {
  const _AuditView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureAdminAuditTitle)),
      body: BlocBuilder<AuditCubit, AuditState>(
        builder: (context, state) {
          return switch (state.status) {
            AuditStatus.initial || AuditStatus.loading => const GlLoader(),
            AuditStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<AuditCubit>().load(),
              ),
            AuditStatus.success when state.items.isEmpty => GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            AuditStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => AuditEventCard(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
