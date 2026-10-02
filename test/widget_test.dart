import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:calculator/app.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Setup mock for SharedPreferences
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    // Build our app and trigger a frame.
    await tester.pumpWidget(UsCalculatorApp(prefs: prefs));

    // Verify that our app builds and shows the main calculator UI (AC button).
    expect(find.text('AC'), findsOneWidget);
    expect(find.text('='), findsOneWidget);
    expect(find.text('Us Calculator'), findsOneWidget);
  });
}
