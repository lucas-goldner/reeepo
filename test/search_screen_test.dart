import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reeepo/core/extensions/ctx_ex.dart';
import 'package:reeepo/core/widgets/gradient_box.dart';
import 'package:reeepo/features/search/screens/search_screen.dart';

import 'widget_test_helper.dart';

void main() {
  group('SearchScreen Widget Tests', () {
    testWidgets('SearchScreen renders without errors', (
      WidgetTester tester,
    ) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: SearchScreen(scrollController: scrollController),
          ),
        ),
      );

      // Then
      expect(find.byType(SearchScreen), findsOneWidget);
      scrollController.dispose();
    });

    testWidgets('SearchScreen displays GradientBox', (
      WidgetTester tester,
    ) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: SearchScreen(scrollController: scrollController),
          ),
        ),
      );

      // Then
      expect(find.byType(GradientBox), findsOneWidget);
      scrollController.dispose();
    });

    testWidgets('SearchScreen displays search icon', (
      WidgetTester tester,
    ) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: SearchScreen(scrollController: scrollController),
          ),
        ),
      );

      // Then
      expect(find.byIcon(Icons.search), findsWidgets);
      scrollController.dispose();
    });

    testWidgets('SearchScreen displays correct title text', (
      WidgetTester tester,
    ) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: SearchScreen(scrollController: scrollController),
          ),
        ),
      );

      // Then
      expect(
        find.byLocalizedText((context) => context.l10n.searchRepositories),
        findsOneWidget,
      );
      scrollController.dispose();
    });

    testWidgets('SearchScreen displays SliverAppBar', (
      WidgetTester tester,
    ) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: SearchScreen(scrollController: scrollController),
          ),
        ),
      );

      // Then
      expect(find.byType(SliverAppBar), findsOneWidget);
      scrollController.dispose();
    });

    testWidgets('SearchScreen displays CustomScrollView', (
      WidgetTester tester,
    ) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: SearchScreen(scrollController: scrollController),
          ),
        ),
      );

      // Then
      expect(find.byType(CustomScrollView), findsOneWidget);
      scrollController.dispose();
    });

    testWidgets('SearchScreen uses provided scroll controller', (
      WidgetTester tester,
    ) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: SearchScreen(scrollController: scrollController),
          ),
        ),
      );

      // Then
      expect(scrollController.hasClients, isTrue);
      scrollController.dispose();
    });

    testWidgets('SearchScreen centers content vertically', (
      WidgetTester tester,
    ) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: SearchScreen(scrollController: scrollController),
          ),
        ),
      );

      // Then
      expect(find.byType(Column), findsWidgets);
      expect(find.byType(Center), findsWidgets);
      scrollController.dispose();
    });
  });
}
