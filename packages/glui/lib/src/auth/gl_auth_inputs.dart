import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

/// Rounded white input field styled for auth screens.
class GlAuthTextField extends StatefulWidget {
  /// Creates a [GlAuthTextField].
  const GlAuthTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.prefixIcon,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.textInputAction = TextInputAction.next,
    this.validator,
  });

  final TextEditingController controller;
  final String hintText;
  final IconData prefixIcon;
  final bool isPassword;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final String? Function(String?)? validator;

  @override
  State<GlAuthTextField> createState() => _GlAuthTextFieldState();
}

class _GlAuthTextFieldState extends State<GlAuthTextField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    final dims = GlDimensions.of(context);
    final scheme = Theme.of(context).colorScheme;

    return TextFormField(
      controller: widget.controller,
      obscureText: widget.isPassword ? _obscure : false,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      validator: widget.validator,
      decoration: InputDecoration(
        hintText: widget.hintText,
        filled: true,
        fillColor: scheme.surface.withValues(alpha: 0.96),
        prefixIcon: Icon(widget.prefixIcon, color: scheme.onSurfaceVariant),
        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () => setState(() => _obscure = !_obscure),
                icon: Icon(
                  _obscure
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: scheme.onSurfaceVariant,
                ),
              )
            : null,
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
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(dims.authFieldRadius),
          borderSide: BorderSide(color: scheme.primary, width: 1.5),
        ),
      ),
    );
  }
}

/// "Remember Me" checkbox + "Forgot Password?" link row.
class GlAuthRememberRow extends StatelessWidget {
  /// Creates a [GlAuthRememberRow].
  const GlAuthRememberRow({
    super.key,
    required this.rememberMe,
    required this.onRememberChanged,
    required this.onForgotPassword,
  });

  final bool rememberMe;
  final ValueChanged<bool> onRememberChanged;
  final VoidCallback onForgotPassword;

  @override
  Widget build(BuildContext context) {
    final l10n = GlJsonLocalizations.of(context);
    final splashTheme = GlSplashThemeExtension.of(context);

    return Row(
      children: [
        SizedBox(
          height: 24,
          width: 24,
          child: Checkbox(
            value: rememberMe,
            onChanged: (value) => onRememberChanged(value ?? false),
            activeColor: splashTheme.buttonBackground,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: () => onRememberChanged(!rememberMe),
          child: Text(
            l10n.authRememberMe,
            style: TextStyle(
              fontSize: 13.5,
              color: splashTheme.descriptionColor,
            ),
          ),
        ),
        const Spacer(),
        TextButton(
          onPressed: onForgotPassword,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            l10n.authForgotPassword,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: splashTheme.titleColor,
            ),
          ),
        ),
      ],
    );
  }
}
