import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';
import 'package:patientapp/src/app/app_config.dart';
import 'package:patientapp/src/core/di/injection_config.dart';
import 'package:patientapp/src/core/di/injection_container.dart';
import 'package:patientapp/src/features/authentication/authentication.dart';
import 'package:patientapp/src/l10n/app_localizations.dart';

void main() {
  setUpAll(() async {
    await getIt.reset();
    await configureDependencies(config: AppConfig.load());
  });

  testWidgets('signup page renders localized labels', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: GlTheme.light(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const SignupPage(),
      ),
    );
    await tester.pump();
    // Name + email fields + the password field's internal GlTextField.
    expect(find.byType(GlTextField), findsNWidgets(3));
    expect(find.byType(GlPasswordField), findsOneWidget);
    expect(find.byType(GlButton), findsOneWidget);
  });
}
