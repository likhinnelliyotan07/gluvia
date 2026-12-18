import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../domain/entities/glucose_reading.dart';
import '../view_model/cgm_cubit.dart';
import '../view_model/cgm_state.dart';

/// Reference history page for the CGM feature.
class GlucoseHistoryPage extends StatelessWidget {
  /// Creates the page.
  const GlucoseHistoryPage({
    super.key,
    required this.cubit,
    required this.title,
    required this.emptyTitle,
    required this.emptyMessage,
    required this.retryLabel,
  });

  /// The feature view model.
  final CgmCubit cubit;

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
        body: BlocBuilder<CgmCubit, CgmState>(
          builder: (context, state) {
            return switch (state.status) {
              CgmStatus.initial || CgmStatus.loading => const GlLoader(),
              CgmStatus.failure => GlErrorState(
                  message: state.errorMessage ?? emptyMessage,
                  retryLabel: retryLabel,
                  onRetry: () => context.read<CgmCubit>().load(),
                ),
              CgmStatus.success when state.readings.isEmpty => GlEmptyState(
                  title: emptyTitle,
                  message: emptyMessage,
                ),
              CgmStatus.success => ListView.separated(
                  padding: const EdgeInsets.all(GlSpacing.lg),
                  itemCount: state.readings.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(height: GlSpacing.sm),
                  itemBuilder: (context, index) {
                    final reading = state.readings[index];
                    final palette = context.glPalette;
                    final rangeColor = switch (reading.range) {
                      GlucoseRange.low => palette.glucoseLow,
                      GlucoseRange.inRange => palette.glucoseInRange,
                      GlucoseRange.high => palette.glucoseHigh,
                    };
                    return Row(
                      children: [
                        Container(
                          width: GlSizes.iconXs,
                          height: GlSizes.iconXs,
                          decoration: BoxDecoration(
                            color: rangeColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: GlSpacing.sm),
                        Text(
                          reading.valueMgDl.toStringAsFixed(0),
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        const SizedBox(width: GlSpacing.md),
                        Text(
                          reading.recordedAt.toIso8601String(),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    );
                  },
                ),
            };
          },
        ),
      ),
    );
  }
}
