import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patientapp/src/app/app.dart';
import 'package:patientapp/src/app/app_config.dart';
import 'package:patientapp/src/core/di/injection_config.dart';
import 'package:patientapp/src/core/di/injection_container.dart';

void main() {
  setUpAll(() async {
    await getIt.reset();
    await configureDependencies(config: AppConfig.load());
  });

  testWidgets('app boots with the router shell', (tester) async {
    await tester.pumpWidget(const GluviaConnectApp());
    await tester.pump();
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
