import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glconstants/glconstants.dart';
import 'package:gldesign/gldesign.dart';
import 'package:patientapp/src/app/app_config.dart';
import 'package:patientapp/src/app/app_theme.dart';
import 'package:patientapp/src/core/di/injection_config.dart';
import 'package:patientapp/src/core/di/injection_container.dart';
import 'package:patientapp/src/features/onboarding/onboarding.dart';
import 'package:patientapp/src/l10n/app_localizations.dart';

void main() {
  setUpAll(() async {
    await getIt.reset();
    await configureDependencies(config: AppConfig.load());
    await PatientAppTheme.load();
  });

  testWidgets('3-step onboarding flow navigates through all steps',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: PatientAppTheme.light,
        localizationsDelegates: [
          ...AppLocalizations.localizationsDelegates,
          GlJsonLocalizations.delegate(directory: AssetConstants.l10nDir),
        ],
        supportedLocales: GlJsonLocalizations.supportedLocales,
        home: const OnboardingPage(),
      ),
    );
    await tester.pumpAndSettle();

    // Step 1
    expect(find.text("Let's complete your profile"), findsOneWidget);
    await tester.ensureVisible(find.text('Next'));
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    // Step 2
    expect(find.text('Diet & Medical Info'), findsOneWidget);
    expect(find.text('Vegetarian'), findsOneWidget);
    expect(find.text('Diabetes'), findsOneWidget);
    await tester.ensureVisible(find.text('Next'));
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    // Step 3
    expect(find.text('Emergency Contact'), findsOneWidget);
    expect(find.text('Complete Setup'), findsOneWidget);
  });
}
