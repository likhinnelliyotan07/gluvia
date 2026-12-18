import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gldesign/gldesign.dart';

class _MemoryAssetBundle extends CachingAssetBundle {
  _MemoryAssetBundle(this.files);

  final Map<String, String> files;

  @override
  Future<ByteData> load(String key) async {
    final content = files[key];
    if (content == null) {
      throw FlutterError('Asset not found: $key');
    }
    final bytes = Uint8List.fromList(utf8.encode(content));
    return ByteData.sublistView(bytes);
  }
}

void main() {
  group('GlDimensions', () {
    test('parses spacing, radius, and splash values from JSON', () {
      final dims = GlDimensions.fromJson({
        'spacing': {'sm': 10, 'lg': 30},
        'radius': {'pill': 500},
        'splash': {'titleFontSize': 38, 'buttonHeight': 56},
      });
      expect(dims.spacingSm, 10);
      expect(dims.spacingLg, 30);
      expect(dims.radiusPill, 500);
      expect(dims.splashTitleFontSize, 38);
      expect(dims.splashButtonHeight, 56);
    });
  });

  group('GlJsonThemeLoader', () {
    test('parses theme colors and splash extension from JSON', () {
      final theme = GlJsonThemeLoader.fromJson({
        'name': 'carepro_light',
        'brightness': 'light',
        'colors': {
          'primary': '#1D4587',
          'background': '#EAF3FF',
        },
        'splash': {
          'titleColor': '#10346A',
          'showMedicalPlus': true,
          'buttonBackground': '#1D4587',
        },
      });
      expect(theme.brightness, Brightness.light);
      expect(theme.colorScheme.primary, const Color(0xFF1D4587));
      final splash = theme.extension<GlSplashThemeExtension>();
      expect(splash, isNotNull);
      expect(splash!.titleColor, const Color(0xFF10346A));
      expect(splash.showMedicalPlus, isTrue);
      expect(splash.buttonBackground, const Color(0xFF1D4587));
    });
  });

  group('GlJsonLocalizations', () {
    test('loads English, Hindi, and Malayalam from JSON assets', () async {
      final bundle = _MemoryAssetBundle({
        'assets/l10n/en.json': jsonEncode({
          'splashAppName': 'MyHealth',
          'splashGetStarted': 'Get Started',
        }),
        'assets/l10n/hi.json': jsonEncode({
          'splashAppName': 'MyHealth',
          'splashGetStarted': 'शुरू करें',
        }),
        'assets/l10n/ml.json': jsonEncode({
          'splashAppName': 'MyHealth',
          'splashGetStarted': 'ആരംഭിക്കുക',
        }),
      });

      final en = await GlJsonLocalizations.load(
        const Locale('en'),
        bundle: bundle,
      );
      final hi = await GlJsonLocalizations.load(
        const Locale('hi'),
        bundle: bundle,
      );
      final ml = await GlJsonLocalizations.load(
        const Locale('ml'),
        bundle: bundle,
      );

      expect(en.splashGetStarted, 'Get Started');
      expect(hi.splashGetStarted, 'शुरू करें');
      expect(ml.splashGetStarted, 'ആരംഭിക്കുക');
    });
  });
}
