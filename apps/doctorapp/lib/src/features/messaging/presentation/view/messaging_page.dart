import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';
import 'package:messaging/messaging.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../widgets/chat_message_tile.dart';

/// Page composing the shared messaging feature for Gluvia Clinical.
class MessagingPage extends StatelessWidget {
  /// Creates the page.
  const MessagingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<MessagingCubit>()..load(),
      child: const _MessagingPageView(),
    );
  }
}

class _MessagingPageView extends StatelessWidget {
  const _MessagingPageView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureMessagingTitle)),
      body: BlocBuilder<MessagingCubit, MessagingState>(
        builder: (context, state) {
          return switch (state.status) {
            MessagingStatus.initial ||
            MessagingStatus.loading =>
              const GlLoader(),
            MessagingStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<MessagingCubit>().load(),
              ),
            MessagingStatus.success when state.items.isEmpty => GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            MessagingStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => ChatMessageTile(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
