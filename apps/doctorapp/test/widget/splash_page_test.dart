import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:doctorapp/src/app/app.dart';
import 'package:doctorapp/src/app/app_config.dart';
import 'package:doctorapp/src/app/app_theme.dart';
import 'package:doctorapp/src/core/di/injection_config.dart';
import 'package:doctorapp/src/core/di/injection_container.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await getIt.reset();
    await configureDependencies(config: AppConfig.load());
    await DoctorAppTheme.load();
  });

  setUp(() {
    GluviaClinicalApp.localeController.setLocale(const Locale('en'));
  });

  testWidgets('renders CarePro splash screen and switches languages',
      (tester) async {
    await tester.pumpWidget(const GluviaClinicalApp());
    await tester.pumpAndSettle();

    expect(find.text('CarePro'), findsOneWidget);
    expect(find.text('Care Smarter. Heal Better.'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    await tester.tap(find.text('हिं'));
    await tester.pumpAndSettle();
    expect(find.text('शुरू करें'), findsOneWidget);

    await tester.tap(find.text('മല'));
    await tester.pumpAndSettle();
    expect(find.text('ആരംഭിക്കുക'), findsOneWidget);
  });
}
