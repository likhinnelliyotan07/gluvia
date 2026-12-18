import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../view_model/follow_ups_cubit.dart';
import '../view_model/follow_ups_state.dart';
import '../widgets/follow_up_task_card.dart';

/// FollowUps page for Gluvia Clinical.
class FollowUpsPage extends StatelessWidget {
  /// Creates the page.
  const FollowUpsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<FollowUpsCubit>()..load(),
      child: const _FollowUpsView(),
    );
  }
}

class _FollowUpsView extends StatelessWidget {
  const _FollowUpsView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureFollowUpsTitle)),
      body: BlocBuilder<FollowUpsCubit, FollowUpsState>(
        builder: (context, state) {
          return switch (state.status) {
            FollowUpsStatus.initial ||
            FollowUpsStatus.loading =>
              const GlLoader(),
            FollowUpsStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<FollowUpsCubit>().load(),
              ),
            FollowUpsStatus.success when state.items.isEmpty => GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            FollowUpsStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => FollowUpTaskCard(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
