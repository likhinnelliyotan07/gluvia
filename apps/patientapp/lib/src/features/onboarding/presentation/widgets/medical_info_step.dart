import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/allergy.dart';
import '../../domain/entities/medical_condition.dart';
import '../view_model/onboarding_cubit.dart';
import '../view_model/onboarding_state.dart';
import 'step_heading.dart';

/// Step 2: allergies and medical conditions picked from backend catalogs.
class MedicalInfoStep extends StatelessWidget {
  /// Creates the step.
  const MedicalInfoStep({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: GlSpacing.lg),
      children: [
        StepHeading(
          title: l10n.onboardingStepMedicalTitle,
          subtitle: l10n.onboardingStepMedicalSubtitle,
        ),
        GlSection(
          heading: Text(
            l10n.onboardingAllergiesTitle,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          child: const _AllergiesSection(),
        ),
        const SizedBox(height: GlSpacing.lg),
        GlSection(
          heading: Text(
            l10n.onboardingMedicalConditionsTitle,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          child: const _ConditionsSection(),
        ),
      ],
    );
  }
}

class _AllergiesSection extends StatelessWidget {
  const _AllergiesSection();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();
    return BlocBuilder<OnboardingCubit, OnboardingState>(
      buildWhen: (previous, current) =>
          previous.allergies != current.allergies ||
          previous.options.allergens != current.options.allergens,
      builder: (context, state) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _OptionChips(
            options: state.options.allergens
                .map((option) => option.displayName)
                .toList(),
            selected:
                state.allergies.map((allergy) => allergy.allergen).toSet(),
            onToggle: (name) => cubit.toggleAllergen(
              state.options.allergens
                  .firstWhere((option) => option.displayName == name),
            ),
          ),
          if (state.allergies.isNotEmpty) ...[
            const SizedBox(height: GlSpacing.md),
            _SelectedAllergyList(allergies: state.allergies),
          ],
        ],
      ),
    );
  }
}

class _ConditionsSection extends StatelessWidget {
  const _ConditionsSection();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();
    return BlocBuilder<OnboardingCubit, OnboardingState>(
      buildWhen: (previous, current) =>
          previous.medicalConditions != current.medicalConditions ||
          previous.options.conditions != current.options.conditions,
      builder: (context, state) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _OptionChips(
            options: state.options.conditions
                .map((option) => option.displayName)
                .toList(),
            selected: state.medicalConditions
                .map((condition) => condition.conditionName)
                .toSet(),
            onToggle: (name) => cubit.toggleCondition(
              state.options.conditions
                  .firstWhere((option) => option.displayName == name),
            ),
          ),
          if (state.medicalConditions.isNotEmpty) ...[
            const SizedBox(height: GlSpacing.md),
            _SelectedConditionList(conditions: state.medicalConditions),
          ],
        ],
      ),
    );
  }
}

class _OptionChips extends StatelessWidget {
  const _OptionChips({
    required this.options,
    required this.selected,
    required this.onToggle,
  });

  final List<String> options;
  final Set<String> selected;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    if (options.isEmpty) {
      return const GlLoader();
    }
    return Wrap(
      spacing: GlSpacing.sm,
      runSpacing: GlSpacing.sm,
      children: [
        for (final option in options)
          FilterChip(
            label: Text(option),
            selected: selected.contains(option),
            onSelected: (_) => onToggle(option),
          ),
      ],
    );
  }
}

class _SelectedAllergyList extends StatelessWidget {
  const _SelectedAllergyList({required this.allergies});

  final List<Allergy> allergies;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();
    return Column(
      children: [
        for (var i = 0; i < allergies.length; i++)
          _SeverityRow(
            title: allergies[i].allergen,
            severity: allergies[i].severity,
            onSeverityChanged: (severity) =>
                cubit.updateAllergySeverity(i, severity),
          ),
      ],
    );
  }
}

class _SeverityRow extends StatelessWidget {
  const _SeverityRow({
    required this.title,
    required this.severity,
    required this.onSeverityChanged,
  });

  final String title;
  final AllergySeverity severity;
  final ValueChanged<AllergySeverity> onSeverityChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _SelectedRow(
      title: title,
      trailing: GlDropdown<AllergySeverity>(
        label: l10n.onboardingAllergySeverityLabel,
        value: severity,
        items: [
          for (final value in AllergySeverity.values)
            DropdownMenuItem(value: value, child: Text(_label(value, l10n))),
        ],
        onChanged: (value) => onSeverityChanged(value ?? severity),
      ),
    );
  }

  static String _label(AllergySeverity severity, AppLocalizations l10n) =>
      switch (severity) {
        AllergySeverity.none => l10n.onboardingSeverityNone,
        AllergySeverity.mild => l10n.onboardingSeverityMild,
        AllergySeverity.moderate => l10n.onboardingSeverityModerate,
        AllergySeverity.severe => l10n.onboardingSeveritySevere,
      };
}

class _SelectedConditionList extends StatelessWidget {
  const _SelectedConditionList({required this.conditions});

  final List<MedicalCondition> conditions;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();
    return Column(
      children: [
        for (var i = 0; i < conditions.length; i++)
          _StatusRow(
            title: conditions[i].conditionName,
            status: conditions[i].status,
            onStatusChanged: (status) => cubit.updateConditionStatus(i, status),
          ),
      ],
    );
  }
}

class _StatusRow extends StatelessWidget {
  const _StatusRow({
    required this.title,
    required this.status,
    required this.onStatusChanged,
  });

  final String title;
  final ConditionStatus status;
  final ValueChanged<ConditionStatus> onStatusChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _SelectedRow(
      title: title,
      trailing: GlDropdown<ConditionStatus>(
        label: l10n.onboardingConditionStatusLabel,
        value: status,
        items: [
          for (final value in ConditionStatus.values)
            DropdownMenuItem(value: value, child: Text(_label(value, l10n))),
        ],
        onChanged: (value) => onStatusChanged(value ?? status),
      ),
    );
  }

  static String _label(ConditionStatus status, AppLocalizations l10n) =>
      switch (status) {
        ConditionStatus.active => l10n.onboardingStatusActive,
        ConditionStatus.managed => l10n.onboardingStatusManaged,
        ConditionStatus.resolved => l10n.onboardingStatusResolved,
      };
}

class _SelectedRow extends StatelessWidget {
  const _SelectedRow({required this.title, required this.trailing});

  final String title;
  final Widget trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: GlSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: GlSpacing.sm),
          trailing,
        ],
      ),
    );
  }
}
