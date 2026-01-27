import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zomato_clone/pages/login_page.dart';

void main() {
  testWidgets('LoginPage has a title and a text field', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: LoginPage()));
    expect(find.text("India's #1 Food Delivery"), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
  });
}
