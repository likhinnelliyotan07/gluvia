import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:coachapp/src/app/app.dart';
import 'package:coachapp/src/app/app_config.dart';
import 'package:coachapp/src/core/di/injection_config.dart';
import 'package:coachapp/src/core/di/injection_container.dart';

void main() {
  setUpAll(() async {
    await getIt.reset();
    await configureDependencies(config: AppConfig.load());
  });

  testWidgets('app boots with the router shell', (tester) async {
    await tester.pumpWidget(const GluviaCareApp());
    await tester.pump();
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
