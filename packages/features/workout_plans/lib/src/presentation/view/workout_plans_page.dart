import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../view_model/workout_plans_cubit.dart';
import '../view_model/workout_plans_state.dart';
import '../widgets/workout_plan_card.dart';

/// Reference page for the workout_plans feature.
///
/// Applications own their screens; this page exists so the package can be
/// previewed in isolation. All user-facing strings are injected by the
/// caller (apps localize them).
class WorkoutPlansPage extends StatelessWidget {
  /// Creates the page.
  const WorkoutPlansPage({
    super.key,
    required this.cubit,
    required this.title,
    required this.emptyTitle,
    required this.emptyMessage,
    required this.retryLabel,
  });

  /// The feature view model.
  final WorkoutPlansCubit cubit;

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
        body: BlocBuilder<WorkoutPlansCubit, WorkoutPlansState>(
          builder: (context, state) {
            return switch (state.status) {
              WorkoutPlansStatus.initial ||
              WorkoutPlansStatus.loading =>
                const GlLoader(),
              WorkoutPlansStatus.failure => GlErrorState(
                  message: state.errorMessage ?? emptyMessage,
                  retryLabel: retryLabel,
                  onRetry: () => context.read<WorkoutPlansCubit>().load(),
                ),
              WorkoutPlansStatus.success when state.items.isEmpty =>
                GlEmptyState(
                  title: emptyTitle,
                  message: emptyMessage,
                ),
              WorkoutPlansStatus.success => ListView.separated(
                  padding: const EdgeInsets.all(GlSpacing.lg),
                  itemCount: state.items.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(height: GlSpacing.md),
                  itemBuilder: (context, index) =>
                      WorkoutPlanCard(item: state.items[index]),
                ),
            };
          },
        ),
      ),
    );
  }
}
