import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patientapp/src/app/app.dart';
import 'package:patientapp/src/app/app_config.dart';
import 'package:patientapp/src/app/app_theme.dart';
import 'package:patientapp/src/core/di/injection_config.dart';
import 'package:patientapp/src/core/di/injection_container.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await getIt.reset();
    await configureDependencies(config: AppConfig.load());
    await PatientAppTheme.load();
  });

  setUp(() {
    GluviaConnectApp.localeController.setLocale(const Locale('en'));
  });

  testWidgets('renders MyHealth splash screen and switches languages',
      (tester) async {
    await tester.pumpWidget(const GluviaConnectApp());
    await tester.pumpAndSettle();

    expect(find.text('MyHealth'), findsOneWidget);
    expect(find.text('Your Health. Our Priority.'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    await tester.tap(find.text('हिं'));
    await tester.pumpAndSettle();
    expect(find.text('शुरू करें'), findsOneWidget);

    await tester.tap(find.text('മല'));
    await tester.pumpAndSettle();
    expect(find.text('ആരംഭിക്കുക'), findsOneWidget);
  });
}
