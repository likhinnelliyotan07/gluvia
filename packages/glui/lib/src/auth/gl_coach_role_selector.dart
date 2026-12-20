import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

/// Option item for [GlRoleSelector].
class GlRoleOption<T> {
  /// Creates a [GlRoleOption].
  const GlRoleOption({
    required this.value,
    required this.label,
    required this.icon,
  });

  final T value;
  final String label;
  final IconData icon;
}

/// Dropdown selector for choosing a role (e.g. Health Coach, Fitness Coach,
/// Diet Coach, Admin) during coach/admin account creation.
class GlRoleSelector<T> extends StatelessWidget {
  /// Creates a [GlRoleSelector].
  const GlRoleSelector({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
  });

  final List<GlRoleOption<T>> options;
  final T selected;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final dims = GlDimensions.of(context);
    final l10n = GlJsonLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    return DropdownButtonFormField<T>(
      initialValue: selected,
      onChanged: (value) {
        if (value != null) onChanged(value);
      },
      decoration: InputDecoration(
        labelText: l10n.authRoleLabel,
        filled: true,
        fillColor: scheme.surface.withValues(alpha: 0.96),
        prefixIcon: Icon(Icons.badge_outlined, color: scheme.onSurfaceVariant),
        contentPadding: EdgeInsets.symmetric(
          horizontal: dims.spacingMd,
          vertical: dims.spacingMd - 2,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(dims.authFieldRadius),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(dims.authFieldRadius),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      items: options
          .map(
            (option) => DropdownMenuItem<T>(
              value: option.value,
              child: Row(
                children: [
                  Icon(option.icon, size: 18, color: scheme.primary),
                  const SizedBox(width: 8),
                  Text(option.label),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}
