import 'package:flutter/material.dart';

import 'gl_text_field.dart';

/// Password field with a visibility toggle.
///
/// The toggle is ephemeral component-local UI state, so `setState` is used
/// here deliberately (primary application state still flows through
/// Cubits).
class GlPasswordField extends StatefulWidget {
  /// Creates a password field.
  const GlPasswordField({
    super.key,
    required this.controller,
    this.label,
    this.validator,
  });

  /// Owns the field text.
  final TextEditingController controller;

  /// Optional localized label.
  final String? label;

  /// Field validator.
  final String? Function(String?)? validator;

  @override
  State<GlPasswordField> createState() => _GlPasswordFieldState();
}

class _GlPasswordFieldState extends State<GlPasswordField> {
  bool _obscured = true;

  @override
  Widget build(BuildContext context) {
    return GlTextField(
      controller: widget.controller,
      label: widget.label,
      validator: widget.validator,
      obscureText: _obscured,
      suffixIcon: IconButton(
        icon: Icon(_obscured ? Icons.visibility_outlined : Icons.visibility),
        onPressed: () => setState(() => _obscured = !_obscured),
      ),
    );
  }
}
