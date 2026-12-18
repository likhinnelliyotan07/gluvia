import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../view_model/video_consultation_cubit.dart';
import '../view_model/video_consultation_state.dart';
import '../widgets/consultation_call_card.dart';

/// Reference page for the video_consultation feature.
///
/// Applications own their screens; this page exists so the package can be
/// previewed in isolation. All user-facing strings are injected by the
/// caller (apps localize them).
class VideoConsultationPage extends StatelessWidget {
  /// Creates the page.
  const VideoConsultationPage({
    super.key,
    required this.cubit,
    required this.title,
    required this.emptyTitle,
    required this.emptyMessage,
    required this.retryLabel,
  });

  /// The feature view model.
  final VideoConsultationCubit cubit;

  /// Localized page title.
  final String title;

  /// Localized empty state title.
  final String emptyTitle;

  /// Localized empty state message.
  final String emptyMessage;

  /// Localized retry label.
  final String retryLabel;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: cubit,
      child: Scaffold(
        appBar: GlAppBar(title: Text(title)),
        body: BlocBuilder<VideoConsultationCubit, VideoConsultationState>(
          builder: (context, state) {
            return switch (state.status) {
              VideoConsultationStatus.initial ||
              VideoConsultationStatus.loading =>
                const GlLoader(),
              VideoConsultationStatus.failure => GlErrorState(
                  message: state.errorMessage ?? emptyMessage,
                  retryLabel: retryLabel,
                  onRetry: () => context.read<VideoConsultationCubit>().load(),
                ),
              VideoConsultationStatus.success when state.items.isEmpty =>
                GlEmptyState(
                  title: emptyTitle,
                  message: emptyMessage,
                ),
              VideoConsultationStatus.success => ListView.separated(
                  padding: const EdgeInsets.all(GlSpacing.lg),
                  itemCount: state.items.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(height: GlSpacing.md),
                  itemBuilder: (context, index) =>
                      ConsultationCallCard(item: state.items[index]),
                ),
            };
          },
        ),
      ),
    );
  }
}
