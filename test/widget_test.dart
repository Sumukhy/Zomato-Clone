import 'package:flutter_test/flutter_test.dart';
import 'package:zomato_clone/main.dart';

void main() {
  testWidgets('Login page smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that our login page has the expected header and hint text.
    expect(find.text('Log in or sign up'), findsOneWidget);
    expect(find.text('Enter Phone Number'), findsOneWidget);
  });
}
