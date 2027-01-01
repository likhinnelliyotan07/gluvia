import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../domain/entities/user_profile.dart';

/// Shows the edit profile sheet and returns when saved.
Future<void> showProfileEditSheet(
  BuildContext context, {
  required UserProfile profile,
  required Future<void> Function(UserProfile) onSave,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => ProfileEditSheet(profile: profile, onSave: onSave),
  );
}

/// Bottom sheet form for editing profile fields.
class ProfileEditSheet extends StatefulWidget {
  /// Creates the sheet.
  const ProfileEditSheet({
    super.key,
    required this.profile,
    required this.onSave,
  });

  /// The profile being edited.
  final UserProfile profile;

  /// Save callback with the updated profile.
  final Future<void> Function(UserProfile) onSave;

  @override
  State<ProfileEditSheet> createState() => _ProfileEditSheetState();
}

class _ProfileEditSheetState extends State<ProfileEditSheet> {
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _dobController;
  late final TextEditingController _emergencyNameController;
  late final TextEditingController _emergencyPhoneController;
  late final TextEditingController _heightController;
  late final TextEditingController _weightController;
  String? _gender;
  String? _bloodGroup;

  bool _saving = false;

  static const List<String> _genders = [
    'male',
    'female',
    'other',
    'prefer_not_to_say',
  ];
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

  @override
  void initState() {
    super.initState();
    final profile = widget.profile;
    _nameController = TextEditingController(text: profile.fullName ?? '');
    _phoneController = TextEditingController(text: profile.phone ?? '');
    _dobController = TextEditingController(
      text: profile.dateOfBirth?.toIso8601String().split('T').first ?? '',
    );
    _emergencyNameController = TextEditingController(
      text: profile.emergencyContactName ?? '',
    );
    _emergencyPhoneController = TextEditingController(
      text: profile.emergencyContactPhone ?? '',
    );
    _heightController = TextEditingController(
      text:
          profile.heightCm == null ? '' : profile.heightCm!.toStringAsFixed(0),
    );
    _weightController = TextEditingController(
      text:
          profile.weightKg == null ? '' : profile.weightKg!.toStringAsFixed(1),
    );
    _gender = profile.gender;
    _bloodGroup = profile.bloodGroup;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _dobController.dispose();
    _emergencyNameController.dispose();
    _emergencyPhoneController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final dobInput = _dobController.text.trim();
    final heightInput = _heightController.text.trim();
    final weightInput = _weightController.text.trim();
    final updated = widget.profile.copyWith(
      fullName: _nameController.text.trim(),
      phone: _phoneController.text.trim(),
      dateOfBirth: dobInput.isEmpty ? null : DateTime.tryParse(dobInput),
      emergencyContactName: _emergencyNameController.text.trim(),
      emergencyContactPhone: _emergencyPhoneController.text.trim(),
      heightCm: heightInput.isEmpty ? null : double.tryParse(heightInput),
      weightKg: weightInput.isEmpty ? null : double.tryParse(weightInput),
      gender: _gender,
      bloodGroup: _bloodGroup,
    );
    setState(() => _saving = true);
    await widget.onSave(updated);
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final json = GlJsonLocalizations.of(context);
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(GlSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              json.translate('profileEditProfile'),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: GlSpacing.lg),
            GlTextField(
              controller: _nameController,
              label: json.translate('profileName'),
            ),
            const SizedBox(height: GlSpacing.md),
            GlTextField(
              controller: _phoneController,
              label: json.translate('profilePhone'),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: GlSpacing.md),
            GlTextField(
              controller: _dobController,
              label: json.translate('profileDateOfBirth'),
              hint: 'YYYY-MM-DD',
              keyboardType: TextInputType.datetime,
            ),
            const SizedBox(height: GlSpacing.md),
            GlDropdown<String>(
              label: json.translate('profileGender'),
              value: _gender,
              items: [
                for (final gender in _genders)
                  DropdownMenuItem(
                    value: gender,
                    child: Text(
                      json.translate('profileGender${_titleCase(gender)}'),
                    ),
                  ),
              ],
              onChanged: (value) => setState(() => _gender = value),
            ),
            const SizedBox(height: GlSpacing.md),
            GlDropdown<String>(
              label: json.translate('profileBloodGroup'),
              value: _bloodGroup,
              items: [
                for (final group in _bloodGroups)
                  DropdownMenuItem(value: group, child: Text(group)),
              ],
              onChanged: (value) => setState(() => _bloodGroup = value),
            ),
            const SizedBox(height: GlSpacing.md),
            Row(
              children: [
                Expanded(
                  child: GlTextField(
                    controller: _heightController,
                    label: json.translate('profileHeight'),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: GlSpacing.md),
                Expanded(
                  child: GlTextField(
                    controller: _weightController,
                    label: json.translate('profileWeight'),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            const SizedBox(height: GlSpacing.md),
            GlTextField(
              controller: _emergencyNameController,
              label: json.translate('profileEmergencyContact'),
            ),
            const SizedBox(height: GlSpacing.md),
            GlTextField(
              controller: _emergencyPhoneController,
              label: json.translate('profileEmergencyContactPhone'),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: GlSpacing.lg),
            GlButton(
              label: json.translate('profileSave'),
              isLoading: _saving,
              onPressed: _saving ? null : _save,
            ),
            const SizedBox(height: GlSpacing.sm),
            GlOutlinedButton(
              label: json.translate('homeCancel'),
              onPressed: _saving ? null : () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }

  static String _titleCase(String value) => value
      .split('_')
      .map(
        (part) =>
            part.isEmpty ? part : part[0].toUpperCase() + part.substring(1),
      )
      .join();
}
