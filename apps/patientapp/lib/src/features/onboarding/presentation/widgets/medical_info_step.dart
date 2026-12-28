import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../domain/entities/onboarding_options.dart';
import '../view_model/onboarding_cubit.dart';
import '../view_model/onboarding_state.dart';
import 'onboarding_chrome.dart';

/// Step 2: Diet Preferences, Allergies, Medical Conditions, and Notes.
class MedicalInfoStep extends StatefulWidget {
  /// Creates Step 2.
  const MedicalInfoStep({
    super.key,
    required this.onNext,
    required this.onBack,
  });

  final VoidCallback onNext;
  final VoidCallback onBack;

  @override
  State<MedicalInfoStep> createState() => _MedicalInfoStepState();
}

class _MedicalInfoStepState extends State<MedicalInfoStep> {
  final _allergyController = TextEditingController();

  @override
  void dispose() {
    _allergyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dims = GlDimensions.of(context);
    final l10n = GlJsonLocalizations.of(context);
    final splashTheme = GlSplashThemeExtension.of(context);
    final cubit = context.read<OnboardingCubit>();

    return BlocBuilder<OnboardingCubit, OnboardingState>(
      builder: (context, state) {
        return Column(
          children: [
            const OnboardingStepDots(activeStep: 1),
            SizedBox(height: dims.spacingMd),
            Text(
              l10n.translate('onboardingStep2Title'),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: dims.authHeadingFontSize - 1,
                fontWeight: FontWeight.w800,
                color: splashTheme.taglineColor,
              ),
            ),
            SizedBox(height: dims.spacingXs),
            Text(
              l10n.translate('onboardingStep2Subtitle'),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13.5,
                color: splashTheme.descriptionColor,
              ),
            ),
            SizedBox(height: dims.spacingMd),
            OnboardingFieldLabel(label: l10n.translate('onboardingDietLabel')),
            SizedBox(height: dims.spacingSm),
            _OptionChipGrid<DietTypeOption>(
              items: state.options.dietTypes.take(4).toList(),
              labelOf: (item) => item.displayName,
              iconOf: (item) => _dietIcon(item.icon),
              isSelected: (item) => state.dietTypeKey == item.key,
              onTap: cubit.selectDietType,
            ),
            SizedBox(height: dims.spacingMd),
            OnboardingFieldLabel(
              label: l10n.translate('onboardingAllergiesLabel'),
            ),
            SizedBox(height: dims.spacingXs + 2),
            OnboardingIconField(
              controller: _allergyController,
              icon: Icons.warning_amber_rounded,
              hintText: l10n.translate('onboardingAllergiesHint'),
              onChanged: cubit.allergiesTextChanged,
              suffixWidget: IconButton(
                icon: const Icon(Icons.cancel_outlined, size: 18),
                onPressed: () {
                  _allergyController.clear();
                  cubit.allergiesTextChanged('');
                },
              ),
            ),
            SizedBox(height: dims.spacingMd),
            OnboardingFieldLabel(
              label: l10n.translate('onboardingConditionsLabel'),
            ),
            SizedBox(height: dims.spacingSm),
            _OptionChipGrid<ConditionOption>(
              items: state.options.conditions.take(5).toList(),
              labelOf: (item) => item.displayName,
              iconOf: (item) => _conditionIcon(item.key),
              isSelected: (item) => state.medicalConditions.any(
                (c) => c.conditionName == item.displayName,
              ),
              onTap: cubit.toggleCondition,
            ),
            SizedBox(height: dims.spacingMd),
            OnboardingFieldLabel(
              label: l10n.translate('onboardingNotesLabel'),
              requiredField: false,
            ),
            SizedBox(height: dims.spacingXs + 2),
            OnboardingIconField(
              icon: Icons.notes_outlined,
              hintText: l10n.translate('onboardingNotesHint'),
              maxLines: 3,
              initialValue: state.medicalNotesInput,
              onChanged: cubit.medicalNotesChanged,
            ),
            SizedBox(height: dims.spacingLg),
            GlAuthPrimaryButton(
              label: l10n.translate('onboardingNext'),
              onPressed: widget.onNext,
            ),
            SizedBox(height: dims.spacingSm),
            TextButton.icon(
              onPressed: widget.onBack,
              icon: const Icon(Icons.arrow_back, size: 16),
              label: Text(l10n.translate('onboardingBack')),
            ),
          ],
        );
      },
    );
  }

  IconData _dietIcon(String key) => switch (key) {
        'leaf' => Icons.eco,
        'meat' => Icons.restaurant,
        'sprout' => Icons.spa,
        _ => Icons.more_horiz,
      };

  IconData _conditionIcon(String key) => switch (key) {
        'diabetes' ||
        'type_1_diabetes' ||
        'type_2_diabetes' =>
          Icons.water_drop,
        'hypertension' => Icons.favorite,
        'thyroid' => Icons.biotech,
        'heart_disease' => Icons.monitor_heart,
        _ => Icons.more_horiz,
      };
}

class _OptionChipGrid<T> extends StatelessWidget {
  const _OptionChipGrid({
    required this.items,
    required this.labelOf,
    required this.iconOf,
    required this.isSelected,
    required this.onTap,
  });

  final List<T> items;
  final String Function(T) labelOf;
  final IconData Function(T) iconOf;
  final bool Function(T) isSelected;
  final ValueChanged<T> onTap;

  @override
  Widget build(BuildContext context) {
    final splashTheme = GlSplashThemeExtension.of(context);
    final scheme = Theme.of(context).colorScheme;

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: items.map((item) {
        final selected = isSelected(item);
        return InkWell(
          onTap: () => onTap(item),
          borderRadius: BorderRadius.circular(999),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: selected
                  ? splashTheme.blobColor1.withValues(alpha: 0.7)
                  : scheme.surface.withValues(alpha: 0.96),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: selected
                    ? splashTheme.buttonBackground
                    : scheme.outlineVariant,
                width: selected ? 1.5 : 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(iconOf(item), size: 17, color: splashTheme.titleColor),
                const SizedBox(width: 6),
                Text(
                  labelOf(item),
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: splashTheme.taglineColor,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
