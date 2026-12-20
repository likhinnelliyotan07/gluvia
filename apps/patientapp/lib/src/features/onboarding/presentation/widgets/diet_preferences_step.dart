import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../domain/entities/onboarding_options.dart';
import '../view_model/onboarding_cubit.dart';
import '../view_model/onboarding_state.dart';
import 'step_heading.dart';

/// Step 3: diet preference picked from the backend catalog with icons.
class DietPreferencesStep extends StatefulWidget {
  /// Creates the step.
  const DietPreferencesStep({super.key});

  @override
  State<DietPreferencesStep> createState() => _DietPreferencesStepState();
}

class _DietPreferencesStepState extends State<DietPreferencesStep> {
  final _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _notesController.addListener(_syncNotes);
  }

  @override
  void dispose() {
    _notesController.removeListener(_syncNotes);
    _notesController.dispose();
    super.dispose();
  }

  void _syncNotes() {
    if (mounted) {
      context.read<OnboardingCubit>().dietNotesChanged(_notesController.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: GlSpacing.lg),
      children: [
        StepHeading(
          title: l10n.onboardingStepDietTitle,
          subtitle: l10n.onboardingStepDietSubtitle,
        ),
        const _DietTypeOptionList(),
        const SizedBox(height: GlSpacing.md),
        GlTextField(
          controller: _notesController,
          label: l10n.onboardingDietNotesLabel,
          keyboardType: TextInputType.multiline,
        ),
      ],
    );
  }
}

class _DietTypeOptionList extends StatelessWidget {
  const _DietTypeOptionList();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();
    return BlocBuilder<OnboardingCubit, OnboardingState>(
      buildWhen: (previous, current) =>
          previous.options.dietTypes != current.options.dietTypes ||
          previous.dietTypeKey != current.dietTypeKey,
      builder: (context, state) {
        if (state.options.dietTypes.isEmpty) {
          return const GlLoader();
        }
        return Column(
          children: [
            for (final option in state.options.dietTypes)
              _DietTypeOptionTile(
                option: option,
                selected: state.dietTypeKey == option.key,
                onTap: () => cubit.selectDietType(option),
              ),
          ],
        );
      },
    );
  }
}

class _DietTypeOptionTile extends StatelessWidget {
  const _DietTypeOptionTile({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final DietTypeOption option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: GlSpacing.sm),
      child: GlCard(
        onTap: onTap,
        child: Row(
          children: [
            Icon(DietOptionIcons.fromName(option.icon), color: scheme.primary),
            const SizedBox(width: GlSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(option.displayName, style: textTheme.titleMedium),
                  if (option.description != null) ...[
                    const SizedBox(height: GlSpacing.xs),
                    Text(
                      option.description!,
                      style: textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (selected)
              Icon(Icons.check_circle, color: scheme.primary)
            else
              Icon(Icons.circle_outlined, color: scheme.outlineVariant),
          ],
        ),
      ),
    );
  }
}

/// Maps backend icon names to Material icons.
///
/// The icon NAME travels with the data (backend catalog); only the glyph
/// lookup stays in the presentation layer.
abstract final class DietOptionIcons {
  /// Resolves the icon for [name], falling back to a generic one.
  static IconData fromName(String name) => switch (name) {
        'leaf' => Icons.eco,
        'meat' => Icons.kebab_dining,
        'sprout' => Icons.grass,
        'egg' => Icons.egg,
        'lotus' => Icons.self_improvement,
        'flame' => Icons.local_fire_department,
        'more' => Icons.category,
        _ => Icons.restaurant,
      };
}
