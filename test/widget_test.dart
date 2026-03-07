// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:reeepo/main.dart';

void main() {
  testWidgets('Display current environment flavor', (
    WidgetTester tester,
  ) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ReeepoApp());

    // Verify that the app displays the environment label.
    expect(find.text('Current environment:'), findsOneWidget);

    // Verify that the default flavor (dev) is displayed.
    // In tests, appFlavor is null, so it defaults to 'dev'
    expect(find.text('dev'), findsOneWidget);
  });
}
