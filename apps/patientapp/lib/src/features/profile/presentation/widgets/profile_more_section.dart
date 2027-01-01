import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glauth/glauth.dart';
import 'package:glui/glui.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injection_container.dart';

/// Account actions: notifications, about and sign out.
class ProfileMoreSection extends StatelessWidget {
  /// Creates the section.
  const ProfileMoreSection({super.key});

  @override
  Widget build(BuildContext context) {
    final json = GlJsonLocalizations.of(context);
    return GlCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            json.translate('profileMore'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: GlSpacing.sm),
          _MoreRow(
            icon: Icons.notifications_outlined,
            label: json.translate('profileNotifications'),
            onTap: () => context.push('/notifications'),
          ),
          _MoreRow(
            icon: Icons.info_outline,
            label: json.translate('profileAbout'),
            value: json.translate('profileAboutValue'),
          ),
          const Divider(height: GlSpacing.lg),
          _MoreRow(
            icon: Icons.logout,
            label: json.translate('profileSignOut'),
            color: Theme.of(context).colorScheme.error,
            onTap: () => getIt<AuthCubit>().signOut(),
          ),
        ],
      ),
    );
  }
}

class _MoreRow extends StatelessWidget {
  const _MoreRow({
    required this.icon,
    required this.label,
    this.value,
    this.color,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String? value;
  final Color? color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final effectiveColor = color ?? scheme.onSurface;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: GlSpacing.md),
        child: Row(
          children: [
            Icon(icon, size: GlSizes.iconSm, color: effectiveColor),
            const SizedBox(width: GlSpacing.md),
            Expanded(
              child: Text(
                label,
                style: textTheme.bodyMedium?.copyWith(color: effectiveColor),
              ),
            ),
            if (value != null) ...[
              Text(
                value!,
                style: textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(width: GlSpacing.sm),
            ],
            if (onTap != null && value == null)
              Icon(
                Icons.chevron_right,
                size: GlSizes.iconSm,
                color: scheme.onSurfaceVariant,
              ),
          ],
        ),
      ),
    );
  }
}
