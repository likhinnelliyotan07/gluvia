import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

import '../splash/gl_splash_painters.dart';

/// Brand header + language dropdown + illustration for login/signup screens.
class GlAuthHeader extends StatelessWidget {
  /// Creates a [GlAuthHeader].
  const GlAuthHeader({
    super.key,
    required this.brandVariant,
    required this.illustrationAsset,
    this.onLocaleSelected,
  });

  final GlSplashBrandVariant brandVariant;
  final String illustrationAsset;
  final ValueChanged<Locale>? onLocaleSelected;

  @override
  Widget build(BuildContext context) {
    final dims = GlDimensions.of(context);
    final splashTheme = GlSplashThemeExtension.of(context);
    final l10n = GlJsonLocalizations.of(context);

    return Column(
      children: [
        if (onLocaleSelected != null)
          Align(
            alignment: Alignment.centerRight,
            child: _LanguageDropdown(
              dims: dims,
              splashTheme: splashTheme,
              l10n: l10n,
              onSelected: onLocaleSelected!,
            ),
          ),
        GlSplashBrandMark(
          variant: brandVariant,
          size: dims.authLogoSize,
          primaryColor: splashTheme.logoPrimary,
          secondaryColor: splashTheme.logoSecondary,
        ),
        SizedBox(height: dims.spacingSm),
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: TextStyle(
              fontSize: dims.authBrandFontSize,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.4,
            ),
            children: [
              TextSpan(
                text: '${l10n.authBrandPrefix} ',
                style: TextStyle(color: splashTheme.taglineColor),
              ),
              TextSpan(
                text: l10n.authBrandSuffix,
                style: TextStyle(color: splashTheme.titleColor),
              ),
            ],
          ),
        ),
        SizedBox(height: dims.spacingXs),
        Text(
          l10n.authTagline,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: dims.authTaglineFontSize,
            fontWeight: FontWeight.w500,
            color: splashTheme.descriptionColor,
          ),
        ),
        SizedBox(height: dims.spacingSm),
        SizedBox(
          height: dims.authIllustrationHeight,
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
              stops: [0.0, 0.06, 0.90, 1.0],
            ).createShader(bounds),
            blendMode: BlendMode.dstIn,
            child: Image.asset(
              illustrationAsset,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ],
    );
  }
}

class _LanguageDropdown extends StatelessWidget {
  const _LanguageDropdown({
    required this.dims,
    required this.splashTheme,
    required this.l10n,
    required this.onSelected,
  });

  final GlDimensions dims;
  final GlSplashThemeExtension splashTheme;
  final GlJsonLocalizations l10n;
  final ValueChanged<Locale> onSelected;

  @override
  Widget build(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode;
    final items = <String, String>{
      'en': l10n.languageFullEnglish,
      'hi': l10n.languageFullHindi,
      'ml': l10n.languageFullMalayalam,
    };
    final activeLabel = items[code] ?? l10n.languageFullEnglish;

    return PopupMenuButton<String>(
      onSelected: (value) => onSelected(Locale(value)),
      itemBuilder: (_) => items.entries
          .map(
            (entry) => PopupMenuItem<String>(
              value: entry.key,
              child: Text(entry.value),
            ),
          )
          .toList(),
      child: Container(
        height: dims.splashLanguageChipHeight,
        padding: EdgeInsets.symmetric(horizontal: dims.spacingSm + 2),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.92),
          borderRadius: BorderRadius.circular(dims.radiusPill),
          border: Border.all(
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              activeLabel,
              style: TextStyle(
                fontSize: dims.splashLanguageChipFontSize,
                fontWeight: FontWeight.w600,
                color: splashTheme.taglineColor,
              ),
            ),
            SizedBox(width: dims.spacingXs),
            Icon(
              Icons.keyboard_arrow_down,
              size: dims.spacingMd,
              color: splashTheme.taglineColor,
            ),
          ],
        ),
      ),
    );
  }
}
