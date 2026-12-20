import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

/// Primary pill CTA button (`Sign In ->` / `Sign Up ->`) for auth screens.
class GlAuthPrimaryButton extends StatelessWidget {
  /// Creates a [GlAuthPrimaryButton].
  const GlAuthPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final dims = GlDimensions.of(context);
    final splashTheme = GlSplashThemeExtension.of(context);

    return SizedBox(
      width: double.infinity,
      height: dims.authButtonHeight,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: splashTheme.buttonBackground,
          foregroundColor: splashTheme.buttonForeground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(dims.radiusPill),
          ),
          elevation: 2,
          shadowColor: splashTheme.buttonBackground.withValues(alpha: 0.35),
        ),
        child: isLoading
            ? SizedBox(
                width: dims.splashButtonIconSize,
                height: dims.splashButtonIconSize,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: splashTheme.buttonForeground,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: dims.splashButtonFontSize,
                      fontWeight: FontWeight.w600,
                      color: splashTheme.buttonForeground,
                    ),
                  ),
                  SizedBox(width: dims.splashButtonIconSpacing),
                  Icon(
                    Icons.arrow_forward,
                    size: dims.splashButtonIconSize,
                    color: splashTheme.buttonForeground,
                  ),
                ],
              ),
      ),
    );
  }
}

/// "or" divider + Google & Apple pill sign-in buttons.
class GlAuthSocialButtons extends StatelessWidget {
  /// Creates a [GlAuthSocialButtons].
  const GlAuthSocialButtons({
    super.key,
    required this.onGooglePressed,
    required this.onApplePressed,
  });

  final VoidCallback? onGooglePressed;
  final VoidCallback? onApplePressed;

  @override
  Widget build(BuildContext context) {
    final dims = GlDimensions.of(context);
    final l10n = GlJsonLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: dims.spacingSm + 2),
          child: Text(
            l10n.authOrDivider,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
              color: scheme.onSurfaceVariant,
            ),
          ),
        ),
        _SocialPillButton(
          height: dims.authSocialButtonHeight,
          radius: dims.radiusPill,
          label: l10n.authContinueGoogle,
          leading: const _GoogleBadge(),
          onPressed: onGooglePressed,
        ),
        SizedBox(height: dims.spacingSm + 2),
        _SocialPillButton(
          height: dims.authSocialButtonHeight,
          radius: dims.radiusPill,
          label: l10n.authContinueApple,
          leading: Icon(Icons.apple, size: 22, color: scheme.onSurface),
          onPressed: onApplePressed,
        ),
      ],
    );
  }
}

class _SocialPillButton extends StatelessWidget {
  const _SocialPillButton({
    required this.height,
    required this.radius,
    required this.label,
    required this.leading,
    required this.onPressed,
  });

  final double height;
  final double radius;
  final String label;
  final Widget leading;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: double.infinity,
      height: height,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: scheme.surface.withValues(alpha: 0.96),
          side: BorderSide(color: scheme.outlineVariant),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            leading,
            const SizedBox(width: 10),
            Text(
              label,
              style: TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w600,
                color: scheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GoogleBadge extends StatelessWidget {
  const _GoogleBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      height: 20,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
      ),
      child: const Text(
        'G',
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w800,
          color: Color(0xFF4285F4),
        ),
      ),
    );
  }
}

/// Footer prompt + action link (`Don't have an account? Sign Up`).
class GlAuthFooterLink extends StatelessWidget {
  /// Creates a [GlAuthFooterLink].
  const GlAuthFooterLink({
    super.key,
    required this.prompt,
    required this.actionLabel,
    required this.onAction,
  });

  final String prompt;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final splashTheme = GlSplashThemeExtension.of(context);
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 4,
      children: [
        Text(
          prompt,
          style: TextStyle(
            fontSize: 13.5,
            color: splashTheme.descriptionColor,
          ),
        ),
        TextButton(
          onPressed: onAction,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            actionLabel,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: splashTheme.titleColor,
            ),
          ),
        ),
      ],
    );
  }
}
