import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reeepo/core/screen/root_screen.dart';
import 'package:reeepo/core/widgets/bottom_bar.dart';
import 'package:reeepo/features/favorites/navigation/favorites_navigator.dart';
import 'package:reeepo/features/search/navigation/search_navigator.dart';

import 'widget_test_helper.dart';

void main() {
  group('RootScreen Widget Tests', () {
    testWidgets('RootScreen renders without errors',
        (WidgetTester tester) async {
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

    testWidgets('RootScreen builds Scaffold widgets',
        (WidgetTester tester) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: RootScreen(),
          ),
        ),
      );

      // Then - There are 2 Scaffolds: one from MaterialApp, one from RootScreen
      expect(find.byType(Scaffold), findsWidgets);
    });

    testWidgets('RootScreen displays BottomBar', (WidgetTester tester) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: RootScreen(),
          ),
        ),
      );

      // Then
      expect(find.byType(BottomBar), findsOneWidget);
    });

    testWidgets('RootScreen displays SearchNavigator initially',
        (WidgetTester tester) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: RootScreen(),
          ),
        ),
      );

      // Then
      expect(find.byType(SearchNavigator), findsOneWidget);
    });

    testWidgets('RootScreen switches to FavoritesNavigator on tab tap',
        (WidgetTester tester) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: RootScreen(),
          ),
        ),
      );

      // Find and tap the favorites icon in the bottom bar
      await tester.tap(find.byIcon(Icons.favorite_outline));
      await tester.pumpAndSettle();

      // Then
      expect(find.byType(FavoritesNavigator), findsOneWidget);
    });

    testWidgets('RootScreen can be initialized with key',
        (WidgetTester tester) async {
      // Given
      const key = ValueKey('root_screen');

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: RootScreen(key: key),
          ),
        ),
      );

      // Then
      expect(find.byKey(key), findsOneWidget);
    });

    testWidgets('RootScreen starts on search tab (index 0)',
        (WidgetTester tester) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: RootScreen(),
          ),
        ),
      );

      // Then
      expect(find.byType(SearchNavigator), findsOneWidget);
      expect(find.byType(FavoritesNavigator), findsNothing);
    });

    testWidgets('RootScreen displays IndexedStack for tab switching',
        (WidgetTester tester) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: RootScreen(),
          ),
        ),
      );

      // Then
      expect(find.byType(IndexedStack), findsOneWidget);
    });
  });
}
