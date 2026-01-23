// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:zomato_clone/main.dart';

void main() {
  testWidgets('Phone number input field test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Find the phone number text field.
    final phoneField = find.byType(TextField);
    expect(phoneField, findsOneWidget);

    // Enter text with mixed characters.
    await tester.enterText(phoneField, 'abc123def');
    await tester.pump();

    // Verify that only the digits were entered.
    expect(find.text('123'), findsOneWidget);
  });
}
