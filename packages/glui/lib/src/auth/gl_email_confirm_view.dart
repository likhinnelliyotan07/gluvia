import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

import '../splash/gl_splash_painters.dart';
import 'gl_auth_buttons.dart';
import 'gl_auth_shell.dart';

/// Pure presentation widget for the Email Confirmation screen.
class GlEmailConfirmView extends StatelessWidget {
  /// Creates a [GlEmailConfirmView].
  const GlEmailConfirmView({
    super.key,
    required this.brandVariant,
    required this.email,
    required this.onResendEmail,
    required this.onBackToSignIn,
    this.isLoading = false,
    this.errorMessage,
    this.infoMessage,
  });

  final GlSplashBrandVariant brandVariant;
  final String email;
  final VoidCallback onResendEmail;
  final VoidCallback onBackToSignIn;
  final bool isLoading;
  final String? errorMessage;
  final String? infoMessage;

  @override
  Widget build(BuildContext context) {
    final dims = GlDimensions.of(context);
    final l10n = GlJsonLocalizations.of(context);
    final splashTheme = GlSplashThemeExtension.of(context);
    final scheme = Theme.of(context).colorScheme;

    return GlAuthShell(
      child: Column(
        children: [
          SizedBox(height: dims.spacingLg),
          GlSplashBrandMark(
            variant: brandVariant,
            size: dims.authLogoSize,
            primaryColor: splashTheme.logoPrimary,
            secondaryColor: splashTheme.logoSecondary,
          ),
          SizedBox(height: dims.spacingLg),
          CircleAvatar(
            radius: 42,
            backgroundColor: splashTheme.blobColor1,
            child: Icon(
              Icons.mark_email_unread_outlined,
              size: 40,
              color: splashTheme.titleColor,
            ),
          ),
          SizedBox(height: dims.spacingLg),
          Text(
            l10n.translate('authConfirmTitle'),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: dims.authHeadingFontSize,
              fontWeight: FontWeight.w800,
              color: splashTheme.taglineColor,
            ),
          ),
          SizedBox(height: dims.spacingSm),
          Text(
            l10n.translate('authConfirmSubtitle', params: {'email': email}),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: dims.authSubheadingFontSize,
              color: splashTheme.descriptionColor,
              height: 1.4,
            ),
          ),
          SizedBox(height: dims.spacingLg),
          if (errorMessage != null || infoMessage != null)
            Container(
              width: double.infinity,
              margin: EdgeInsets.only(bottom: dims.spacingMd),
              padding: EdgeInsets.all(dims.spacingSm + 4),
              decoration: BoxDecoration(
                color: (errorMessage != null ? scheme.error : scheme.primary)
                    .withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(dims.radiusMd),
              ),
              child: Text(
                errorMessage ?? infoMessage!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: errorMessage != null ? scheme.error : scheme.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          GlAuthPrimaryButton(
            label: l10n.translate('authResendConfirmButton'),
            isLoading: isLoading,
            onPressed: email.isEmpty ? null : onResendEmail,
          ),
          SizedBox(height: dims.spacingMd),
          TextButton.icon(
            onPressed: onBackToSignIn,
            icon: const Icon(Icons.arrow_back, size: 16),
            label: Text(l10n.translate('authBackToSignIn')),
          ),
        ],
      ),
    );
  }
}
