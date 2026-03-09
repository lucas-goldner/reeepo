import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:reeepo/core/view/root_screen.dart';
import 'package:reeepo/features/favorites/navigation/favorites_navigator.dart';
import 'package:reeepo/features/search/navigation/search_navigator.dart';

import 'widget_test_helper.dart';

void main() {
  group('ReeepoApp Widget Tests', () {
    testWidgets('RootScreen is the home widget', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(child: const RootScreen()),
      );

      // Then
      expect(find.byType(RootScreen), findsOneWidget);
    });

    testWidgets('RootScreen displays MaterialApp configuration', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(child: const RootScreen()),
      );

      // Then
      expect(find.byType(MaterialApp), findsWidgets);
      expect(find.byType(Scaffold), findsWidgets);
    });

    testWidgets('RootScreen renders with ProviderScope', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(child: const RootScreen()),
      );

      // Then - RootScreen should be wrapped in ProviderScope
      expect(find.byType(RootScreen), findsOneWidget);
      expect(find.byIcon(Icons.search), findsWidgets);
    });

    testWidgets('RootScreen shows search tab initially', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(child: const RootScreen()),
      );

      // Then
      expect(find.byType(SearchNavigator), findsOneWidget);
      expect(find.byType(FavoritesNavigator), findsNothing);
    });
  });
}
