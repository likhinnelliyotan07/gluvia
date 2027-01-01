import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../view_model/profile_cubit.dart';
import '../view_model/profile_state.dart';
import '../widgets/profile_edit_sheet.dart';
import '../widgets/profile_header_card.dart';
import '../widgets/profile_info_section.dart';
import '../widgets/profile_more_section.dart';
import '../widgets/profile_preferences_section.dart';

/// Profile page for Gluvia Connect.
///
/// Shows the signed-in patient's profile, lets them edit it, switch
/// theme and language, and reach account actions (sign out).
class ProfilePage extends StatelessWidget {
  /// Creates the page.
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ProfileCubit>()..load(),
      child: const _ProfileView(),
    );
  }
}

class _ProfileView extends StatelessWidget {
  const _ProfileView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureProfileTitle)),
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          return switch (state.status) {
            ProfileStatus.initial || ProfileStatus.loading => const GlLoader(),
            ProfileStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<ProfileCubit>().load(),
              ),
            ProfileStatus.saving => const GlLoader(),
            ProfileStatus.success => () {
                final profile = state.profile;
                if (profile == null) {
                  return GlEmptyState(
                    title: l10n.commonEmptyTitle,
                    message: l10n.commonEmptyMessage,
                  );
                }
                return _ProfileContent(state: state);
              }(),
          };
        },
      ),
    );
  }
}

class _ProfileContent extends StatelessWidget {
  const _ProfileContent({required this.state});

  final ProfileState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileCubit>();
    final json = GlJsonLocalizations.of(context);
    final profile = state.profile!;
    return RefreshIndicator(
      onRefresh: cubit.load,
      child: ListView(
        padding: const EdgeInsets.all(GlSpacing.lg),
        children: [
          ProfileHeaderCard(profile: profile),
          const SizedBox(height: GlSpacing.lg),
          ProfileInfoSection(
            profile: profile,
            onEdit: () => showProfileEditSheet(
              context,
              profile: profile,
              onSave: cubit.save,
            ),
          ),
          const SizedBox(height: GlSpacing.lg),
          const ProfilePreferencesSection(),
          const SizedBox(height: GlSpacing.lg),
          const ProfileMoreSection(),
          if (state.successMessage != null) ...[
            const SizedBox(height: GlSpacing.md),
            Text(
              json.translate('profileSaved'),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
          ],
          if (state.errorMessage != null) ...[
            const SizedBox(height: GlSpacing.md),
            Text(
              state.errorMessage!,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.error,
                  ),
            ),
          ],
        ],
      ),
    );
  }
}
