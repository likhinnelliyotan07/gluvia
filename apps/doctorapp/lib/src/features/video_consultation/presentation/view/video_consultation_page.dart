import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';
import 'package:video_consultation/video_consultation.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../widgets/consultation_call_tile.dart';

/// Page composing the shared video_consultation feature for Gluvia Clinical.
class VideoConsultationPage extends StatelessWidget {
  /// Creates the page.
  const VideoConsultationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<VideoConsultationCubit>()..load(),
      child: const _VideoConsultationPageView(),
    );
  }
}

class _VideoConsultationPageView extends StatelessWidget {
  const _VideoConsultationPageView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: GlAppBar(title: Text(l10n.featureVideoConsultationTitle)),
      body: BlocBuilder<VideoConsultationCubit, VideoConsultationState>(
        builder: (context, state) {
          return switch (state.status) {
            VideoConsultationStatus.initial ||
            VideoConsultationStatus.loading =>
              const GlLoader(),
            VideoConsultationStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<VideoConsultationCubit>().load(),
              ),
            VideoConsultationStatus.success when state.items.isEmpty =>
              GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            VideoConsultationStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => ConsultationCallTile(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
