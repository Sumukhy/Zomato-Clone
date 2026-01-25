// This is a basic Flutter widget test.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zomato_clone/pages/login_page.dart';

void main() {
  testWidgets('LoginPage renders correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    // Verify that the login page title is displayed.
    expect(find.text("India's #1 Food Delivery"), findsOneWidget);
    // Verify that the login prompt is displayed.
    expect(find.text('Log in or sign up'), findsOneWidget);
  });
}
