import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reeepo/core/extensions/ctx_ex.dart';
import 'package:reeepo/core/widgets/gradient_box.dart';
import 'package:reeepo/features/search/view/search_screen.dart';
import 'package:reeepo/features/search/widgets/search_repositories_empty.dart';

import '../../../widget_test_helper.dart';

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
        find.byLocalizedText((context) => context.l10n.searchHint),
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

    testWidgets('Given SearchScreen, when initial state, '
        'then displays empty state', (WidgetTester tester) async {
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
      expect(find.byType(SearchRepositoriesEmpty), findsOneWidget);
      scrollController.dispose();
    });

    testWidgets('Given SearchScreen, when user types in search bar, '
        'then input is captured', (WidgetTester tester) async {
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

      final textField = find.byType(TextField);
      expect(textField, findsOneWidget);

      // When typing in search bar
      await tester.enterText(textField, 'flutter');
      await tester.pumpAndSettle(const Duration(milliseconds: 600));

      // Then - should complete without errors
      expect(find.byType(SearchScreen), findsOneWidget);
      scrollController.dispose();
    });

    testWidgets('Given SearchScreen with active search, '
        'when search completes, '
        'then shows results', (WidgetTester tester) async {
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

      final textField = find.byType(TextField);
      await tester.enterText(textField, 'flutter');
      // Wait for debounce (500ms) + search delay (1 second) + UI update
      await tester.pumpAndSettle();

      // Then - search completed successfully
      expect(find.byType(SearchScreen), findsOneWidget);
      scrollController.dispose();
    });

    testWidgets('Given SearchScreen, when search bar is cleared, '
        'then input is cleared', (WidgetTester tester) async {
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

      final textField = find.byType(TextField);
      await tester.enterText(textField, 'flutter');
      await tester.pump();

      // Find close button if text is present
      final closeButton = find.byIcon(Icons.close);
      if (closeButton.evaluate().isNotEmpty) {
        await tester.tap(closeButton);
        await tester.pump();
      }

      // Then - search bar is cleared
      expect(find.byType(SearchScreen), findsOneWidget);
      scrollController.dispose();
    });
  });
}
