// This is a basic Flutter widget test for the String Calculator app.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:incubytes/main.dart';

void main() {
  testWidgets('String Calculator app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const StringCalculatorApp());

    // Verify that the app loads with the correct title.
    expect(find.text('String Calculator - TDD Demo'), findsOneWidget);
    expect(find.text('String Calculator'), findsOneWidget);
    
    // Verify that the input field is present.
    expect(find.byType(TextField), findsOneWidget);
    
    // Verify that the Calculate and Clear buttons are present.
    expect(find.text('Calculate'), findsOneWidget);
    expect(find.text('Clear'), findsOneWidget);
  });
}
