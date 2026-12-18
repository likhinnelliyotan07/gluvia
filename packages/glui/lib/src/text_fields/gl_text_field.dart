import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

/// Text field styled with Gluvia input tokens.
class GlTextField extends StatelessWidget {
  /// Creates a text field.
  const GlTextField({
    super.key,
    required this.controller,
    this.label,
    this.hint,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType,
    this.validator,
    this.enabled = true,
  });

  /// Owns the field text.
  final TextEditingController controller;

  /// Optional localized label.
  final String? label;

  /// Optional localized hint.
  final String? hint;

  /// Optional leading icon.
  final Widget? prefixIcon;

  /// Optional trailing widget.
  final Widget? suffixIcon;

  /// Whether to hide the input.
  final bool obscureText;

  /// Keyboard type.
  final TextInputType? keyboardType;

  /// Field validator.
  final String? Function(String?)? validator;

  /// Whether the field is enabled.
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: GlInputStyles.field(
        context,
        label: label,
        hint: hint,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
      ),
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
      enabled: enabled,
    );
  }
}
