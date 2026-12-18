import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../view_model/care_team_cubit.dart';
import '../view_model/care_team_state.dart';
import '../widgets/care_team_member_card.dart';

/// CareTeam page for Gluvia Connect.
class CareTeamPage extends StatelessWidget {
  /// Creates the page.
  const CareTeamPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<CareTeamCubit>()..load(),
      child: const _CareTeamView(),
    );
  }
}

class _CareTeamView extends StatelessWidget {
  const _CareTeamView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureCareTeamTitle)),
      body: BlocBuilder<CareTeamCubit, CareTeamState>(
        builder: (context, state) {
          return switch (state.status) {
            CareTeamStatus.initial ||
            CareTeamStatus.loading =>
              const GlLoader(),
            CareTeamStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<CareTeamCubit>().load(),
              ),
            CareTeamStatus.success when state.items.isEmpty => GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            CareTeamStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => CareTeamMemberCard(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
