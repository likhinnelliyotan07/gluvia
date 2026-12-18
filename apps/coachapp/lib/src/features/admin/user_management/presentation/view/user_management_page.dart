import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../../core/di/injection_container.dart';
import '../../../../../core/extensions/context_extensions.dart';
import '../view_model/user_management_cubit.dart';
import '../view_model/user_management_state.dart';
import '../widgets/managed_user_card.dart';

/// UserManagement page for Gluvia Care.
class UserManagementPage extends StatelessWidget {
  /// Creates the page.
  const UserManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<UserManagementCubit>()..load(),
      child: const _UserManagementView(),
    );
  }
}

class _UserManagementView extends StatelessWidget {
  const _UserManagementView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureAdminUserManagementTitle)),
      body: BlocBuilder<UserManagementCubit, UserManagementState>(
        builder: (context, state) {
          return switch (state.status) {
            UserManagementStatus.initial ||
            UserManagementStatus.loading =>
              const GlLoader(),
            UserManagementStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<UserManagementCubit>().load(),
              ),
            UserManagementStatus.success when state.items.isEmpty =>
              GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            UserManagementStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => ManagedUserCard(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
