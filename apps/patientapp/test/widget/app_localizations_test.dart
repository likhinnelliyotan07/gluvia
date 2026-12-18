import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patientapp/src/l10n/app_localizations.dart';

Future<void> pumpL10n(WidgetTester tester, String locale) {
  return tester.pumpWidget(
    MaterialApp(
      locale: Locale(locale),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) => Text(
          AppLocalizations.of(context).loginSubtitle,
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('renders English strings', (tester) async {
    await pumpL10n(tester, 'en');
    expect(find.text('Welcome back to Gluvia Connect.'), findsOneWidget);
  });

  testWidgets('renders Malayalam strings', (tester) async {
    await pumpL10n(tester, 'ml');
    expect(find.text('ഗ്ലൂവിയ കണക്ടിലേക്ക് സ്വാഗതം.'), findsOneWidget);
  });
}
