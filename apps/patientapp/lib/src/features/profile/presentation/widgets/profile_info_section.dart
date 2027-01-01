import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../domain/entities/user_profile.dart';

/// Personal details section with an edit action.
class ProfileInfoSection extends StatelessWidget {
  /// Creates the section.
  const ProfileInfoSection({super.key, required this.profile, this.onEdit});

  /// The profile to render.
  final UserProfile profile;

  /// Edit action.
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    final json = GlJsonLocalizations.of(context);
    return GlCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  json.translate('profilePersonalInfo'),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.edit_outlined),
                tooltip: json.translate('profileEditProfile'),
                onPressed: onEdit,
              ),
            ],
          ),
          const SizedBox(height: GlSpacing.sm),
          _InfoRow(
            icon: Icons.cake_outlined,
            label: json.translate('profileDateOfBirth'),
            value: _formatDate(profile.dateOfBirth),
          ),
          _InfoRow(
            icon: Icons.phone_outlined,
            label: json.translate('profilePhone'),
            value: profile.phone,
          ),
          _InfoRow(
            icon: Icons.bloodtype_outlined,
            label: json.translate('profileBloodGroup'),
            value: profile.bloodGroup,
          ),
          _InfoRow(
            icon: Icons.height_outlined,
            label: json.translate('profileHeight'),
            value: profile.heightCm == null
                ? null
                : '${profile.heightCm!.toStringAsFixed(0)} cm',
          ),
          _InfoRow(
            icon: Icons.monitor_weight_outlined,
            label: json.translate('profileWeight'),
            value: profile.weightKg == null
                ? null
                : '${profile.weightKg!.toStringAsFixed(1)} kg',
          ),
          _InfoRow(
            icon: Icons.emergency_outlined,
            label: json.translate('profileEmergencyContact'),
            value: (profile.emergencyContactName == null ||
                    profile.emergencyContactName!.isEmpty)
                ? null
                : '${profile.emergencyContactName}'
                    '${profile.emergencyContactPhone == null ? '' : ' · ${profile.emergencyContactPhone}'}',
          ),
        ],
      ),
    );
  }

  static String? _formatDate(DateTime? date) {
    if (date == null) {
      return null;
    }
    final local = date.toLocal();
    final month = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ][local.month - 1];
    return '${local.day} $month ${local.year}';
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label, this.value});

  final IconData icon;
  final String label;
  final String? value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final json = GlJsonLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: GlSpacing.xs),
      child: Row(
        children: [
          Icon(icon, size: GlSizes.iconSm, color: scheme.primary),
          const SizedBox(width: GlSpacing.md),
          Expanded(
            child: Text(label, style: textTheme.bodyMedium),
          ),
          Text(
            value ?? json.translate('profileNotSet'),
            style: textTheme.bodyMedium?.copyWith(
              color: value == null ? scheme.onSurfaceVariant : scheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
