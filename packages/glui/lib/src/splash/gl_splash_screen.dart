import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

import 'gl_splash_painters.dart';

/// Shared splash screen for Patient (`MyHealth`), Doctor (`CarePro`), and
/// Coach/Admin (`TeamWell`) applications.
///
/// Consumes all dimensions from [GlDimensions], all colors from
/// [GlSplashThemeExtension], and all copy from [GlJsonLocalizations].
class GlSplashScreen extends StatelessWidget {
  /// Creates a [GlSplashScreen].
  const GlSplashScreen({
    super.key,
    required this.brandVariant,
    required this.illustrationAsset,
    required this.onGetStarted,
    this.onLocaleSelected,
  });

  /// Top brand emblem variant.
  final GlSplashBrandVariant brandVariant;

  /// Asset path to the central character illustration.
  final String illustrationAsset;

  /// Invoked when the user taps the primary "Get Started ->" button.
  final VoidCallback onGetStarted;

  /// Optional callback to switch the active [Locale] (`en`, `hi`, `ml`).
  final ValueChanged<Locale>? onLocaleSelected;

  @override
  Widget build(BuildContext context) {
    final dims = GlDimensions.of(context);
    final splashTheme = GlSplashThemeExtension.of(context);
    final l10n = GlJsonLocalizations.of(context);
    final activeLang = Localizations.localeOf(context).languageCode;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              splashTheme.backgroundTop,
              splashTheme.backgroundBottom,
            ],
          ),
        ),
        child: CustomPaint(
          painter: GlSplashBackgroundPainter(splashTheme: splashTheme),
          child: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: dims.splashMaxContentWidth,
                ),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    dims.splashHorizontalPadding,
                    dims.splashTopPadding,
                    dims.splashHorizontalPadding,
                    dims.splashBottomPadding,
                  ),
                  child: Column(
                    children: [
                      if (onLocaleSelected != null)
                        Align(
                          alignment: Alignment.centerRight,
                          child: _LanguageSwitcher(
                            activeLang: activeLang,
                            dims: dims,
                            splashTheme: splashTheme,
                            l10n: l10n,
                            onSelected: onLocaleSelected!,
                          ),
                        ),
                      SizedBox(height: dims.spacingSm),
                      GlSplashBrandMark(
                        variant: brandVariant,
                        size: dims.splashLogoSize,
                        primaryColor: splashTheme.logoPrimary,
                        secondaryColor: splashTheme.logoSecondary,
                      ),
                      SizedBox(height: dims.splashLogoToTitleSpacing),
                      Text(
                        l10n.splashAppName,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: dims.splashTitleFontSize,
                          fontWeight: FontWeight.w800,
                          color: splashTheme.titleColor,
                          letterSpacing: -0.5,
                          height: 1.1,
                        ),
                      ),
                      SizedBox(height: dims.splashTitleToTaglineSpacing),
                      Text(
                        l10n.splashTagline,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: dims.splashTaglineFontSize,
                          fontWeight: FontWeight.w600,
                          color: splashTheme.taglineColor,
                          height: 1.25,
                        ),
                      ),
                      SizedBox(height: dims.splashTaglineToDescriptionSpacing),
                      Text(
                        l10n.splashDescription,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: dims.splashDescriptionFontSize,
                          fontWeight: FontWeight.w400,
                          color: splashTheme.descriptionColor,
                          height: 1.38,
                        ),
                      ),
                      SizedBox(
                        height: dims.splashDescriptionToIllustrationSpacing,
                      ),
                      Expanded(
                        child: Center(
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              maxHeight: dims.splashIllustrationMaxHeight,
                            ),
                            child: ShaderMask(
                              shaderCallback: (bounds) => const LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.white,
                                  Colors.white,
                                  Colors.transparent,
                                ],
                                stops: [0.0, 0.06, 0.92, 1.0],
                              ).createShader(bounds),
                              blendMode: BlendMode.dstIn,
                              child: ClipRRect(
                                borderRadius:
                                    BorderRadius.circular(dims.radiusLg),
                                child: Image.asset(
                                  illustrationAsset,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: dims.splashIllustrationToButtonSpacing),
                      SizedBox(
                        width: dims.splashButtonWidth,
                        height: dims.splashButtonHeight,
                        child: ElevatedButton(
                          onPressed: onGetStarted,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: splashTheme.buttonBackground,
                            foregroundColor: splashTheme.buttonForeground,
                            elevation: 2,
                            shadowColor: splashTheme.buttonBackground
                                .withValues(alpha: 0.35),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(dims.radiusPill),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: dims.spacingLg,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Flexible(
                                child: Text(
                                  l10n.splashGetStarted,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: dims.splashButtonFontSize,
                                    fontWeight: FontWeight.w600,
                                    color: splashTheme.buttonForeground,
                                  ),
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
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LanguageSwitcher extends StatelessWidget {
  const _LanguageSwitcher({
    required this.activeLang,
    required this.dims,
    required this.splashTheme,
    required this.l10n,
    required this.onSelected,
  });

  final String activeLang;
  final GlDimensions dims;
  final GlSplashThemeExtension splashTheme;
  final GlJsonLocalizations l10n;
  final ValueChanged<Locale> onSelected;

  @override
  Widget build(BuildContext context) {
    final items = [
      ('en', l10n.languageEnglish),
      ('hi', l10n.languageHindi),
      ('ml', l10n.languageMalayalam),
    ];
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < items.length; i++) ...[
          if (i > 0) SizedBox(width: dims.splashLanguageChipSpacing),
          _buildChip(items[i].$1, items[i].$2),
        ],
      ],
    );
  }

  Widget _buildChip(String code, String label) {
    final isSelected = activeLang == code;
    return InkWell(
      onTap: () => onSelected(Locale(code)),
      borderRadius: BorderRadius.circular(dims.radiusPill),
      child: Container(
        height: dims.splashLanguageChipHeight,
        padding: EdgeInsets.symmetric(horizontal: dims.spacingSm),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected
              ? splashTheme.buttonBackground
              : splashTheme.buttonBackground.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(dims.radiusPill),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: dims.splashLanguageChipFontSize,
            fontWeight: FontWeight.w600,
            color: isSelected
                ? splashTheme.buttonForeground
                : splashTheme.titleColor,
          ),
        ),
      ),
    );
  }
}
