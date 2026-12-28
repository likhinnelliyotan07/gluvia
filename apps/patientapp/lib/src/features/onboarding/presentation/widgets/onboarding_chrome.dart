import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

/// Top navigation bar for onboarding steps (circular back + optional skip).
class OnboardingTopBar extends StatelessWidget {
  /// Creates an [OnboardingTopBar].
  const OnboardingTopBar({
    super.key,
    required this.onBack,
    this.onSkip,
    this.skipLabel,
  });

  final VoidCallback onBack;
  final VoidCallback? onSkip;
  final String? skipLabel;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final splashTheme = GlSplashThemeExtension.of(context);

    return Row(
      children: [
        InkWell(
          onTap: onBack,
          borderRadius: BorderRadius.circular(999),
          child: Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: scheme.surface.withValues(alpha: 0.9),
              border: Border.all(color: scheme.outlineVariant),
            ),
            child:
                Icon(Icons.arrow_back, size: 18, color: splashTheme.titleColor),
          ),
        ),
        const Spacer(),
        if (onSkip != null && skipLabel != null)
          TextButton(
            onPressed: onSkip,
            child: Text(
              skipLabel!,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: splashTheme.titleColor,
              ),
            ),
          ),
      ],
    );
  }
}

/// 3-step horizontal progress indicator (`1 — 2 — 3`).
class OnboardingStepDots extends StatelessWidget {
  /// Creates an [OnboardingStepDots].
  const OnboardingStepDots({super.key, required this.activeStep});

  final int activeStep;

  @override
  Widget build(BuildContext context) {
    final splashTheme = GlSplashThemeExtension.of(context);
    final scheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < 3; i++) ...[
          if (i > 0)
            Container(
              width: 38,
              height: 2,
              color: i <= activeStep
                  ? splashTheme.buttonBackground
                  : scheme.outlineVariant,
            ),
          Container(
            width: 28,
            height: 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: i == activeStep
                  ? splashTheme.buttonBackground
                  : scheme.surface,
              border: Border.all(
                color: i <= activeStep
                    ? splashTheme.buttonBackground
                    : scheme.outlineVariant,
                width: 1.5,
              ),
            ),
            child: Text(
              '${i + 1}',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: i == activeStep
                    ? splashTheme.buttonForeground
                    : scheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// Field label with optional red required asterisk (`*`).
class OnboardingFieldLabel extends StatelessWidget {
  /// Creates an [OnboardingFieldLabel].
  const OnboardingFieldLabel({
    super.key,
    required this.label,
    this.requiredField = true,
  });

  final String label;
  final bool requiredField;

  @override
  Widget build(BuildContext context) {
    final splashTheme = GlSplashThemeExtension.of(context);
    return Align(
      alignment: Alignment.centerLeft,
      child: RichText(
        text: TextSpan(
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w600,
            color: splashTheme.taglineColor,
          ),
          children: [
            TextSpan(text: label),
            if (requiredField)
              TextSpan(
                text: ' *',
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
          ],
        ),
      ),
    );
  }
}

/// Rounded white input field with leading icon badge and optional unit suffix.
class OnboardingIconField extends StatelessWidget {
  /// Creates an [OnboardingIconField].
  const OnboardingIconField({
    super.key,
    required this.icon,
    required this.hintText,
    required this.onChanged,
    this.controller,
    this.initialValue,
    this.unitText,
    this.keyboardType = TextInputType.text,
    this.maxLines = 1,
    this.suffixWidget,
  });

  final IconData icon;
  final String hintText;
  final ValueChanged<String> onChanged;
  final TextEditingController? controller;
  final String? initialValue;
  final String? unitText;
  final TextInputType keyboardType;
  final int maxLines;
  final Widget? suffixWidget;

  @override
  Widget build(BuildContext context) {
    final dims = GlDimensions.of(context);
    final scheme = Theme.of(context).colorScheme;
    final splashTheme = GlSplashThemeExtension.of(context);

    return TextFormField(
      controller: controller,
      initialValue: controller == null ? initialValue : null,
      onChanged: onChanged,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hintText,
        filled: true,
        fillColor: scheme.surface.withValues(alpha: 0.96),
        prefixIcon: Container(
          margin: const EdgeInsets.all(6),
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: splashTheme.blobColor1.withValues(alpha: 0.65),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 18, color: splashTheme.titleColor),
        ),
        suffixIcon: suffixWidget ??
            (unitText == null
                ? null
                : Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    alignment: Alignment.center,
                    width: 66,
                    child: Text(
                      unitText!,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  )),
        contentPadding: EdgeInsets.symmetric(
          horizontal: dims.spacingMd,
          vertical: dims.spacingSm + 4,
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
    );
  }
}
