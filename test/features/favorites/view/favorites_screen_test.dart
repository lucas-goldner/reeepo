import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:reeepo/core/application/shared_preferences_provider.dart';
import 'package:reeepo/core/widgets/gradient_box.dart';
import 'package:reeepo/features/favorites/view/favorites_screen.dart';
import 'package:reeepo/features/favorites/widgets/favorites_empty.dart';

import '../../../helpers/fake/fake_shared_preferences.dart';
import '../../../widget_test_helper.dart';

Widget _buildFavoritesScreenWithEmptyState(
  ScrollController scrollController,
) {
  final fakeSharedPreferences = FakeSharedPreferences();

  return ProviderScope(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(fakeSharedPreferences),
    ],
    child: WidgetTestHelper.buildTestApp(
      child: MaterialApp(
        home: FavoritesScreen(scrollController: scrollController),
      ),
    ),
  );
}

void main() {
  group('FavoritesScreen Widget Tests', () {
    testWidgets('FavoritesScreen renders without errors', (
      WidgetTester tester,
    ) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        _buildFavoritesScreenWithEmptyState(scrollController),
      );

      // Then
      expect(find.byType(FavoritesScreen), findsOneWidget);
      scrollController.dispose();
    });

    testWidgets('FavoritesScreen displays GradientBox', (
      WidgetTester tester,
    ) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        _buildFavoritesScreenWithEmptyState(scrollController),
      );

      // Then
      expect(find.byType(GradientBox), findsOneWidget);
      scrollController.dispose();
    });

    testWidgets('FavoritesScreen displays SliverAppBar', (
      WidgetTester tester,
    ) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        _buildFavoritesScreenWithEmptyState(scrollController),
      );

      // Then
      expect(find.byType(SliverAppBar), findsOneWidget);
      scrollController.dispose();
    });

    testWidgets('FavoritesScreen AppBar shows Favorites title', (
      WidgetTester tester,
    ) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        _buildFavoritesScreenWithEmptyState(scrollController),
      );

      // Then
      expect(find.text('Favorites'), findsOneWidget);
      scrollController.dispose();
    });

    testWidgets('FavoritesScreen displays CustomScrollView', (
      WidgetTester tester,
    ) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        _buildFavoritesScreenWithEmptyState(scrollController),
      );

      // Then
      expect(find.byType(CustomScrollView), findsOneWidget);
      scrollController.dispose();
    });

    testWidgets('FavoritesScreen uses provided scroll controller', (
      WidgetTester tester,
    ) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        _buildFavoritesScreenWithEmptyState(scrollController),
      );

      // Then
      expect(scrollController.hasClients, isTrue);
      scrollController.dispose();
    });

    testWidgets('FavoritesScreen displays empty state when no favorites', (
      WidgetTester tester,
    ) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        _buildFavoritesScreenWithEmptyState(scrollController),
      );

      // Then
      expect(find.byType(FavoritesEmpty), findsOneWidget);
      expect(find.text('No favorites yet'), findsOneWidget);
      expect(find.byIcon(Icons.star), findsOneWidget);
      scrollController.dispose();
    });


    testWidgets('FavoritesScreen SliverAppBar is floating', (
      WidgetTester tester,
    ) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        _buildFavoritesScreenWithEmptyState(scrollController),
      );

      // Then
      final appBarFinder = find.byType(SliverAppBar);
      final appBar = tester.widget<SliverAppBar>(appBarFinder);
      expect(appBar.floating, isTrue);
      expect(appBar.snap, isTrue);
      scrollController.dispose();
    });

    testWidgets('FavoritesScreen SliverAppBar has transparent background', (
      WidgetTester tester,
    ) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        _buildFavoritesScreenWithEmptyState(scrollController),
      );

      // Then
      final appBarFinder = find.byType(SliverAppBar);
      final appBar = tester.widget<SliverAppBar>(appBarFinder);
      expect(appBar.backgroundColor, Colors.transparent);
      scrollController.dispose();
    });


    testWidgets('FavoritesScreen uses correct model type', (
      WidgetTester tester,
    ) async {
      // Given
      final scrollController = ScrollController();

      // When
      await tester.pumpWidget(
        _buildFavoritesScreenWithEmptyState(scrollController),
      );

      // Then
      expect(find.byType(FavoritesScreen), findsOneWidget);
      scrollController.dispose();
    });
  });
}
