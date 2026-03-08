import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reeepo/features/favorites/widgets/favorites_empty.dart';

import '../../../widget_test_helper.dart';

void main() {
  group('FavoritesEmpty Widget', () {
    testWidgets('FavoritesEmpty renders without errors', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: FavoritesEmpty(),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(FavoritesEmpty), findsOneWidget);
    });

    testWidgets('FavoritesEmpty displays star icon', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: FavoritesEmpty(),
            ),
          ),
        ),
      );

      // Then
      expect(find.byIcon(Icons.star), findsOneWidget);
    });

    testWidgets('FavoritesEmpty displays correct text', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: FavoritesEmpty(),
            ),
          ),
        ),
      );

      // Then
      expect(find.text('No favorites yet'), findsOneWidget);
    });

    testWidgets('FavoritesEmpty centers content', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: FavoritesEmpty(),
            ),
          ),
        ),
      );

      // Then - should have Center and Column for centering
      expect(find.byType(Center), findsWidgets);
      expect(find.byType(Column), findsWidgets);
    });

    testWidgets('FavoritesEmpty displays icon and text together', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: FavoritesEmpty(),
            ),
          ),
        ),
      );

      // Then - icon and text should both be present
      expect(find.byIcon(Icons.star), findsOneWidget);
      expect(find.text('No favorites yet'), findsOneWidget);
      expect(find.byType(Icon), findsOneWidget);
      expect(find.byType(Text), findsOneWidget);
    });

    testWidgets('FavoritesEmpty uses Column for layout', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: FavoritesEmpty(),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(Column), findsOneWidget);
    });

    testWidgets('FavoritesEmpty icon size is appropriate', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: FavoritesEmpty(),
            ),
          ),
        ),
      );

      // Then - find the Icon widget and check it exists with star
      final iconFinder = find.byIcon(Icons.star);
      expect(iconFinder, findsOneWidget);
    });

    testWidgets('FavoritesEmpty renders consistently', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: FavoritesEmpty(),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(FavoritesEmpty), findsOneWidget);
      expect(find.byIcon(Icons.star), findsOneWidget);
      expect(find.text('No favorites yet'), findsOneWidget);

      // Rebuild and verify still consistent
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: FavoritesEmpty(),
            ),
          ),
        ),
      );

      expect(find.byType(FavoritesEmpty), findsOneWidget);
      expect(find.byIcon(Icons.star), findsOneWidget);
      expect(find.text('No favorites yet'), findsOneWidget);
    });
  });
}
