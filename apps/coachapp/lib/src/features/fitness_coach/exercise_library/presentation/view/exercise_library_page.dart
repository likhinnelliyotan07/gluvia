import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../../core/di/injection_container.dart';
import '../../../../../core/extensions/context_extensions.dart';
import '../view_model/exercise_library_cubit.dart';
import '../view_model/exercise_library_state.dart';
import '../widgets/library_exercise_card.dart';

/// ExerciseLibrary page for Gluvia Care.
class ExerciseLibraryPage extends StatelessWidget {
  /// Creates the page.
  const ExerciseLibraryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ExerciseLibraryCubit>()..load(),
      child: const _ExerciseLibraryView(),
    );
  }
}

class _ExerciseLibraryView extends StatelessWidget {
  const _ExerciseLibraryView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar:
          GlAppBar(title: Text(l10n.featureFitnessCoachExerciseLibraryTitle)),
      body: BlocBuilder<ExerciseLibraryCubit, ExerciseLibraryState>(
        builder: (context, state) {
          return switch (state.status) {
            ExerciseLibraryStatus.initial ||
            ExerciseLibraryStatus.loading =>
              const GlLoader(),
            ExerciseLibraryStatus.failure => GlErrorState(
                message: state.errorMessage ?? l10n.commonErrorTitle,
                retryLabel: l10n.commonRetry,
                onRetry: () => context.read<ExerciseLibraryCubit>().load(),
              ),
            ExerciseLibraryStatus.success when state.items.isEmpty =>
              GlEmptyState(
                title: l10n.commonEmptyTitle,
                message: l10n.commonEmptyMessage,
              ),
            ExerciseLibraryStatus.success => ListView.separated(
                padding: const EdgeInsets.all(GlSpacing.lg),
                itemCount: state.items.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: GlSpacing.md),
                itemBuilder: (context, index) => LibraryExerciseCard(
                  item: state.items[index],
                ),
              ),
          };
        },
      ),
    );
  }
}
