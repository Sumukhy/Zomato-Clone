import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:zomato_clone/pages/login_page.dart';

void main() {
  testWidgets('LoginPage has a text field with a phone keyboard',
      (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(GetMaterialApp(home: LoginPage()));

    // Verify that the text field has the correct keyboard type.
    expect(find.byType(TextField), findsOneWidget);
    TextField textField = tester.widget(find.byType(TextField));
    expect(textField.keyboardType, TextInputType.phone);
  });
}
