import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../domain/entities/user_profile.dart';

/// Gradient header with avatar, name, email and role badge.
class ProfileHeaderCard extends StatelessWidget {
  /// Creates the header card.
  const ProfileHeaderCard({super.key, required this.profile});

  /// The profile to render.
  final UserProfile profile;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final json = GlJsonLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(GlSpacing.xl),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [scheme.primary, scheme.primaryContainer],
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: scheme.onPrimary.withValues(alpha: 0.25),
            ),
            child: GlAvatar(
              text: profile.fullName ?? profile.email,
              imageUrl: profile.avatarUrl,
              size: GlAvatarSize.lg,
            ),
          ),
          const SizedBox(height: GlSpacing.md),
          Text(
            profile.fullName ?? json.translate('profileAnonymous'),
            style: textTheme.titleLarge?.copyWith(color: scheme.onPrimary),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: GlSpacing.xs),
          Text(
            profile.email,
            style: textTheme.bodySmall?.copyWith(
              color: scheme.onPrimary.withValues(alpha: 0.85),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: GlSpacing.sm),
          GlBadge(
            label: _roleLabel(profile.role, json),
            tone: GlBadgeTone.success,
          ),
        ],
      ),
    );
  }

  String _roleLabel(String? role, GlJsonLocalizations json) =>
      json.translate('profileRole${_capitalize(role ?? 'patient')}');

  static String _capitalize(String value) =>
      value.isEmpty ? value : value[0].toUpperCase() + value.substring(1);
}
