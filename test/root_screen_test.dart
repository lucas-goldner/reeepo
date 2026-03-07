import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reeepo/core/screen/root_screen.dart';

import 'widget_test_helper.dart';

void main() {
  group('RootScreen Widget Tests', () {
    testWidgets('RootScreen renders without errors', (WidgetTester tester) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: RootScreen(),
          ),
        ),
      );

      // Then
      expect(find.byType(RootScreen), findsOneWidget);
    });

    testWidgets('RootScreen builds a Scaffold widget', (WidgetTester tester) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: RootScreen(),
          ),
        ),
      );

      // Then
      expect(find.byType(Scaffold), findsOneWidget);
    });

    testWidgets('RootScreen can be initialized with key', (WidgetTester tester) async {
      // Given
      const key = ValueKey('root_screen');

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: RootScreen(key: key),
          ),
        ),
      );

      // Then
      expect(find.byKey(key), findsOneWidget);
    });
  });
}
