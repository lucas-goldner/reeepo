import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reeepo/features/favorites/view/favorites_screen.dart';

import '../../../widget_test_helper.dart';

void main() {
  group('FavoritesScreen Widget Tests', () {
    testWidgets('FavoritesScreen renders without errors',
        (WidgetTester tester) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: FavoritesScreen(scrollController: scrollController),
          ),
        ),
      );

      // Then
      expect(find.byType(FavoritesScreen), findsOneWidget);
      scrollController.dispose();
    });

    testWidgets('FavoritesScreen displays Scaffold',
        (WidgetTester tester) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: FavoritesScreen(scrollController: scrollController),
          ),
        ),
      );

      // Then
      expect(find.byType(Scaffold), findsOneWidget);
      scrollController.dispose();
    });

    testWidgets('FavoritesScreen displays favorite icon',
        (WidgetTester tester) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: FavoritesScreen(scrollController: scrollController),
          ),
        ),
      );

      // Then
      expect(find.byIcon(Icons.favorite), findsOneWidget);
      scrollController.dispose();
    });

    testWidgets('FavoritesScreen displays correct placeholder text',
        (WidgetTester tester) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: FavoritesScreen(scrollController: scrollController),
          ),
        ),
      );

      // Then
      expect(find.text('No favorites yet'), findsOneWidget);
      scrollController.dispose();
    });

    testWidgets('FavoritesScreen displays SliverAppBar',
        (WidgetTester tester) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: FavoritesScreen(scrollController: scrollController),
          ),
        ),
      );

      // Then
      expect(find.byType(SliverAppBar), findsOneWidget);
      scrollController.dispose();
    });

    testWidgets('FavoritesScreen AppBar shows Favorites title',
        (WidgetTester tester) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: FavoritesScreen(scrollController: scrollController),
          ),
        ),
      );

      // Then
      expect(find.text('Favorites'), findsOneWidget);
      scrollController.dispose();
    });

    testWidgets('FavoritesScreen displays CustomScrollView',
        (WidgetTester tester) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: FavoritesScreen(scrollController: scrollController),
          ),
        ),
      );

      // Then
      expect(find.byType(CustomScrollView), findsOneWidget);
      scrollController.dispose();
    });

    testWidgets('FavoritesScreen uses provided scroll controller',
        (WidgetTester tester) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: FavoritesScreen(scrollController: scrollController),
          ),
        ),
      );

      // Then
      expect(scrollController.hasClients, isTrue);
      scrollController.dispose();
    });

    testWidgets('FavoritesScreen centers content vertically',
        (WidgetTester tester) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: FavoritesScreen(scrollController: scrollController),
          ),
        ),
      );

      // Then
      expect(find.byType(Column), findsOneWidget);
      final columnFinder = find.byType(Column);
      final column = tester.widget<Column>(columnFinder);
      expect(column.mainAxisAlignment, MainAxisAlignment.center);
      scrollController.dispose();
    });
  });
}
