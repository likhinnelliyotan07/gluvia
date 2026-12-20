import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glconstants/glconstants.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';
import 'package:patientapp/src/app/app_config.dart';
import 'package:patientapp/src/app/app_theme.dart';
import 'package:patientapp/src/core/di/injection_config.dart';
import 'package:patientapp/src/core/di/injection_container.dart';
import 'package:patientapp/src/features/authentication/authentication.dart';
import 'package:patientapp/src/l10n/app_localizations.dart';

void main() {
  setUpAll(() async {
    await getIt.reset();
    await configureDependencies(config: AppConfig.load());
    await PatientAppTheme.load();
  });

  testWidgets('signup page renders Gluvia Connect signup UI', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: PatientAppTheme.light,
        localizationsDelegates: [
          ...AppLocalizations.localizationsDelegates,
          GlJsonLocalizations.delegate(directory: AssetConstants.l10nDir),
        ],
        supportedLocales: GlJsonLocalizations.supportedLocales,
        home: const SignupPage(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(GlSignupView<UserRole>), findsOneWidget);
    expect(find.byType(GlAuthTextField), findsNWidgets(3));
    expect(find.byType(GlAuthPrimaryButton), findsOneWidget);
    expect(find.text('Create Account'), findsOneWidget);
  });
}
