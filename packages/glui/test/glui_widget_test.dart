import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

Widget _wrap(Widget child) => MaterialApp(
      theme: GlTheme.light(),
      home: Scaffold(body: child),
    );

void main() {
  testWidgets('GlCard renders its child', (tester) async {
    await tester.pumpWidget(_wrap(const GlCard(child: Text('card content'))));
    expect(find.text('card content'), findsOneWidget);
  });

  testWidgets('GlEmptyState renders title and message', (tester) async {
    await tester.pumpWidget(
      _wrap(const GlEmptyState(title: 'empty', message: 'no data')),
    );
    expect(find.text('empty'), findsOneWidget);
    expect(find.text('no data'), findsOneWidget);
  });

  testWidgets('GlBadge renders label', (tester) async {
    await tester.pumpWidget(_wrap(const GlBadge(label: 'status')));
    expect(find.text('status'), findsOneWidget);
  });
}
