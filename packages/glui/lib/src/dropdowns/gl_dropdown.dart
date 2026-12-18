import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

/// Dropdown field styled with Gluvia tokens.
class GlDropdown<T> extends StatelessWidget {
  /// Creates a dropdown.
  const GlDropdown({
    super.key,
    required this.items,
    required this.label,
    this.value,
    this.onChanged,
    this.prefixIcon,
  });

  /// Dropdown items.
  final List<DropdownMenuItem<T>> items;

  /// Localized field label.
  final String label;

  /// Currently selected value.
  final T? value;

  /// Selection callback.
  final ValueChanged<T?>? onChanged;

  /// Optional leading icon.
  final Widget? prefixIcon;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      items: items,
      initialValue: value,
      onChanged: onChanged,
      decoration: GlInputStyles.field(
        context,
        label: label,
        prefixIcon: prefixIcon,
      ),
    );
  }
}
