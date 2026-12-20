import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../core/extensions/context_extensions.dart';
import 'step_heading.dart';
import '../../domain/entities/patient_profile_details.dart';
import '../view_model/onboarding_cubit.dart';

/// Step 1: personal details form.
class PatientDetailsStep extends StatefulWidget {
  /// Creates the step.
  const PatientDetailsStep({super.key});

  @override
  State<PatientDetailsStep> createState() => _PatientDetailsStepState();
}

class _PatientDetailsStepState extends State<PatientDetailsStep> {
  final _dateOfBirthController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emergencyNameController = TextEditingController();
  final _emergencyPhoneController = TextEditingController();
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();

  PatientGender? _gender;
  String? _bloodGroup;

  @override
  void initState() {
    super.initState();
    void bind(
      TextEditingController controller,
      void Function(OnboardingCubit, String) update,
    ) {
      controller.addListener(() {
        if (mounted) {
          update(context.read<OnboardingCubit>(), controller.text);
        }
      });
    }

    bind(_dateOfBirthController,
        (cubit, text) => cubit.dateOfBirthChanged(text));
    bind(_phoneController, (cubit, text) => cubit.phoneChanged(text));
    bind(
      _emergencyNameController,
      (cubit, text) => cubit.emergencyContactNameChanged(text),
    );
    bind(
      _emergencyPhoneController,
      (cubit, text) => cubit.emergencyContactPhoneChanged(text),
    );
    bind(_heightController, (cubit, text) => cubit.heightChanged(text));
    bind(_weightController, (cubit, text) => cubit.weightChanged(text));
  }

  @override
  void dispose() {
    _dateOfBirthController.dispose();
    _phoneController.dispose();
    _emergencyNameController.dispose();
    _emergencyPhoneController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<OnboardingCubit>();
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: GlSpacing.lg),
      children: [
        StepHeading(
          title: l10n.onboardingStepPersonalTitle,
          subtitle: l10n.onboardingStepPersonalSubtitle,
        ),
        GlTextField(
          controller: _dateOfBirthController,
          label: l10n.onboardingDateOfBirthLabel,
          hint: l10n.onboardingDateOfBirthHint,
          keyboardType: TextInputType.datetime,
        ),
        const SizedBox(height: GlSpacing.md),
        GlDropdown<PatientGender>(
          label: l10n.onboardingGenderLabel,
          value: _gender,
          items: [
            _genderItem(PatientGender.male, l10n.onboardingGenderMale),
            _genderItem(PatientGender.female, l10n.onboardingGenderFemale),
            _genderItem(PatientGender.other, l10n.onboardingGenderOther),
            _genderItem(
              PatientGender.preferNotToSay,
              l10n.onboardingGenderPreferNotToSay,
            ),
          ],
          onChanged: (value) => setState(() {
            _gender = value;
            cubit.genderChanged(value);
          }),
        ),
        const SizedBox(height: GlSpacing.md),
        GlTextField(
          controller: _phoneController,
          label: l10n.onboardingPhoneLabel,
          keyboardType: TextInputType.phone,
        ),
        const SizedBox(height: GlSpacing.md),
        GlTextField(
          controller: _emergencyNameController,
          label: l10n.onboardingEmergencyContactNameLabel,
        ),
        const SizedBox(height: GlSpacing.md),
        GlTextField(
          controller: _emergencyPhoneController,
          label: l10n.onboardingEmergencyContactPhoneLabel,
          keyboardType: TextInputType.phone,
        ),
        const SizedBox(height: GlSpacing.md),
        Row(
          children: [
            Expanded(
              child: GlTextField(
                controller: _heightController,
                label: l10n.onboardingHeightLabel,
                keyboardType: TextInputType.number,
              ),
            ),
            const SizedBox(width: GlSpacing.md),
            Expanded(
              child: GlTextField(
                controller: _weightController,
                label: l10n.onboardingWeightLabel,
                keyboardType: TextInputType.number,
              ),
            ),
          ],
        ),
        const SizedBox(height: GlSpacing.md),
        GlDropdown<String>(
          label: l10n.onboardingBloodGroupLabel,
          value: _bloodGroup,
          items: [
            for (final group in _bloodGroups)
              DropdownMenuItem(value: group, child: Text(group)),
          ],
          onChanged: (value) => setState(() {
            _bloodGroup = value;
            cubit.bloodGroupChanged(value);
          }),
        ),
      ],
    );
  }

  static const List<String> _bloodGroups = [
    'A+',
    'A-',
    'B+',
    'B-',
    'AB+',
    'AB-',
    'O+',
    'O-',
  ];

  DropdownMenuItem<PatientGender> _genderItem(
    PatientGender gender,
    String label,
  ) =>
      DropdownMenuItem(value: gender, child: Text(label));
}
