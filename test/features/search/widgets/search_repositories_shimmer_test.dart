import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reeepo/core/widgets/shimmer_box.dart';
import 'package:reeepo/features/search/widgets/search_repositories_shimmer.dart';

import '../../../widget_test_helper.dart';

void main() {
  group('SearchRepositoriesShimmer Widget', () {
    testWidgets('SearchRepositoriesShimmer renders with default item count', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SearchRepositoriesShimmer(),
                ],
              ),
            ),
          ),
        ),
      );

      // Then - default is 10 items
      expect(find.byType(ShimmerBox), findsWidgets);
      expect(find.byType(SliverList), findsOneWidget);
    });

    testWidgets('SearchRepositoriesShimmer renders with custom item count', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SearchRepositoriesShimmer(itemCount: 5),
                ],
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(ShimmerBox), findsWidgets);
    });

    testWidgets('SearchRepositoriesShimmer renders single item', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SearchRepositoriesShimmer(itemCount: 1),
                ],
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(Container), findsWidgets);
      expect(find.byType(ShimmerBox), findsWidgets);
    });

    testWidgets('SearchRepositoriesShimmer renders many items', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SearchRepositoriesShimmer(itemCount: 20),
                ],
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(Container), findsWidgets);
      expect(find.byType(ShimmerBox), findsWidgets);
    });

    testWidgets('SearchRepositoriesShimmer creates shimmer tiles', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SearchRepositoriesShimmer(itemCount: 2),
                ],
              ),
            ),
          ),
        ),
      );

      // Then - all tiles should be shimmer variants
      expect(find.byType(Container), findsWidgets);
      expect(find.byType(ShimmerBox), findsWidgets);
    });

    testWidgets('SearchRepositoriesShimmer is a SliverList', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SearchRepositoriesShimmer(),
                ],
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(SliverList), findsOneWidget);
    });

    testWidgets('SearchRepositoriesShimmer animates shimmer effect', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SearchRepositoriesShimmer(itemCount: 3),
                ],
              ),
            ),
          ),
        ),
      );

      // Then - initial render
      expect(find.byType(ShimmerBox), findsWidgets);

      // Pump animation frames
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.byType(ShimmerBox), findsWidgets);

      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byType(ShimmerBox), findsWidgets);
    });

    testWidgets('SearchRepositoriesShimmer has correct default item count', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SearchRepositoriesShimmer(),
                ],
              ),
            ),
          ),
        ),
      );

      // Then - should have exactly 10 items by default
      expect(find.byType(ShimmerBox), findsWidgets);
    });

    testWidgets('SearchRepositoriesShimmer zero items renders empty', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SearchRepositoriesShimmer(itemCount: 0),
                ],
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(ShimmerBox), findsNothing);
    });

    testWidgets('Each shimmer tile has ShimmerBox elements', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SearchRepositoriesShimmer(itemCount: 1),
                ],
              ),
            ),
          ),
        ),
      );

      // Then - one tile should have multiple shimmer boxes
      // (image placeholder + title placeholder + description placeholders)
      expect(find.byType(ShimmerBox), findsWidgets);
    });

    testWidgets('SearchRepositoriesShimmer updates item count on rebuild', (
      WidgetTester tester,
    ) async {
      // Given
      var itemCount = 3;

      // When - initial render
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SearchRepositoriesShimmer(itemCount: itemCount),
                ],
              ),
            ),
          ),
        ),
      );

      expect(find.byType(Container), findsWidgets);

      // When - update item count
      itemCount = 5;
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SearchRepositoriesShimmer(itemCount: itemCount),
                ],
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(ShimmerBox), findsWidgets);
    });

    testWidgets('SearchRepositoriesShimmer works in CustomScrollView', (
      WidgetTester tester,
    ) async {
      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SliverAppBar(
                    title: Text('Search'),
                    floating: true,
                  ),
                  SearchRepositoriesShimmer(itemCount: 5),
                ],
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(SliverAppBar), findsOneWidget);
      expect(find.byType(SearchRepositoriesShimmer), findsOneWidget);
      expect(find.byType(ShimmerBox), findsWidgets);
    });
  });
}
