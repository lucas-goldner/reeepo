import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reeepo/features/favorites/widgets/favorites_list.dart';
import 'package:reeepo/features/repo_detail/model/repo_detail.dart';

import '../../../widget_test_helper.dart';

void main() {
  group('FavoritesList Widget', () {
    testWidgets('FavoritesList renders with empty list', (
      WidgetTester tester,
    ) async {
      // Given
      const favorites = <RepoDetail>[];

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: const MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [FavoritesList(favorites: favorites)],
              ),
            ),
          ),
        ),
      );

      // Then - no tiles are rendered for empty list
      expect(find.byType(InkWell), findsNothing);
      expect(find.byType(CustomScrollView), findsOneWidget);
    });

    testWidgets('FavoritesList renders single favorite', (
      WidgetTester tester,
    ) async {
      // Given
      final favorites = [
        RepoDetail(
          id: RepoDetailId('1'),
          fullName: 'Test/Repo',
          description: 'Test Description',
        ),
      ];

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [FavoritesList(favorites: favorites)],
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(FavoritesList), findsOneWidget);
      expect(find.byType(InkWell), findsWidgets);
      expect(find.text('Test/Repo'), findsOneWidget);
      expect(find.text('Test Description'), findsOneWidget);
    });

    testWidgets('FavoritesList renders multiple favorites', (
      WidgetTester tester,
    ) async {
      // Given
      final favorites = [
        RepoDetail(
          id: RepoDetailId('1'),
          fullName: 'Repo 1',
          description: 'Description 1',
        ),
        RepoDetail(
          id: RepoDetailId('2'),
          fullName: 'Repo 2',
          description: 'Description 2',
        ),
        RepoDetail(
          id: RepoDetailId('3'),
          fullName: 'Repo 3',
          description: 'Description 3',
        ),
      ];

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [FavoritesList(favorites: favorites)],
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(InkWell), findsWidgets);
      expect(find.text('Repo 1'), findsOneWidget);
      expect(find.text('Repo 2'), findsOneWidget);
      expect(find.text('Repo 3'), findsOneWidget);
    });

    testWidgets('FavoritesList calls onRepositoryTap callback', (
      WidgetTester tester,
    ) async {
      // Given
      final favorites = [RepoDetail(id: RepoDetailId('1'), fullName: 'Repo 1')];
      RepoDetail? tappedRepo;

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  FavoritesList(
                    favorites: favorites,
                    onRepositoryTap: (repo) => tappedRepo = repo,
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      // Tap the first InkWell (the tile itself, not the star)
      final inkWells = find.byType(InkWell);
      await tester.tap(inkWells.first);
      await tester.pumpAndSettle();

      // Then
      expect(tappedRepo, isNotNull);
      expect(tappedRepo?.fullName, equals('Repo 1'));
    });

    testWidgets('FavoritesList callback provides correct favorite', (
      WidgetTester tester,
    ) async {
      // Given
      final repo1 = RepoDetail(id: RepoDetailId('1'), fullName: 'First Repo');
      final repo2 = RepoDetail(id: RepoDetailId('2'), fullName: 'Second Repo');
      final favorites = [repo1, repo2];
      RepoDetail? tappedRepo;

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  FavoritesList(
                    favorites: favorites,
                    onRepositoryTap: (repo) => tappedRepo = repo,
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      // Tap the second tile's InkWell
      final inkWells = find.byType(InkWell);
      // Each tile has 2 InkWells (tile + star), so second tile's
      // main InkWell is at index 2
      await tester.tap(inkWells.at(2));
      await tester.pumpAndSettle();

      // Then
      expect(tappedRepo?.fullName, equals('Second Repo'));
      expect(tappedRepo?.id.value, equals('2'));
    });

    testWidgets('FavoritesList calls onFavoriteTap when star is tapped', (
      WidgetTester tester,
    ) async {
      // Given
      final favorites = [RepoDetail(id: RepoDetailId('1'), fullName: 'Repo 1')];
      RepoDetail? favoriteRemovedRepo;

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  FavoritesList(
                    favorites: favorites,
                    onFavoriteTap: (repo) => favoriteRemovedRepo = repo,
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      // Tap the star icon's InkWell (the second InkWell)
      final inkWells = find.byType(InkWell);
      await tester.tap(inkWells.at(1));
      await tester.pumpAndSettle();

      // Then
      expect(favoriteRemovedRepo, isNotNull);
      expect(favoriteRemovedRepo?.fullName, equals('Repo 1'));
    });

    testWidgets('FavoritesList handles null callbacks', (
      WidgetTester tester,
    ) async {
      // Given
      final favorites = [RepoDetail(id: RepoDetailId('1'), fullName: 'Repo 1')];

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [FavoritesList(favorites: favorites)],
              ),
            ),
          ),
        ),
      );

      // Then - should not throw error
      final inkWells = find.byType(InkWell);
      await tester.tap(inkWells.first);
      await tester.pumpAndSettle();

      expect(find.byType(InkWell), findsWidgets);
    });

    testWidgets('FavoritesList is a SliverList', (WidgetTester tester) async {
      // Given
      final favorites = [RepoDetail(id: RepoDetailId('1'), fullName: 'Repo')];

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [FavoritesList(favorites: favorites)],
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.byType(SliverList), findsOneWidget);
    });

    testWidgets('FavoritesList creates correct number of tiles', (
      WidgetTester tester,
    ) async {
      // Given
      final favorites = List.generate(
        5,
        (index) =>
            RepoDetail(id: RepoDetailId('$index'), fullName: 'Repo $index'),
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [FavoritesList(favorites: favorites)],
              ),
            ),
          ),
        ),
      );

      // Then - 5 tiles, each with 2 InkWells (tile + star) = 10 InkWells total
      expect(find.byType(InkWell), findsNWidgets(10));
    });

    testWidgets('FavoritesList preserves favorite data', (
      WidgetTester tester,
    ) async {
      // Given
      final favorites = [
        RepoDetail(
          id: RepoDetailId('123'),
          fullName: 'google/flutter',
          description: 'The Flutter framework and related packages.',
          ownerAvatarUrl: 'https://example.com/flutter.png',
        ),
      ];

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [FavoritesList(favorites: favorites)],
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.text('google/flutter'), findsOneWidget);
      expect(
        find.text('The Flutter framework and related packages.'),
        findsOneWidget,
      );
    });

    testWidgets('FavoritesList updates when favorites change', (
      WidgetTester tester,
    ) async {
      // Given
      var favorites = [
        RepoDetail(id: RepoDetailId('1'), fullName: 'Initial Repo'),
      ];

      // When - initial render
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [FavoritesList(favorites: favorites)],
              ),
            ),
          ),
        ),
      );

      expect(find.text('Initial Repo'), findsOneWidget);

      // Update favorites
      favorites = [RepoDetail(id: RepoDetailId('2'), fullName: 'Updated Repo')];

      // When - rebuild with new favorites
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [FavoritesList(favorites: favorites)],
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.text('Updated Repo'), findsOneWidget);
    });

    testWidgets('FavoritesList displays star icons for each favorite', (
      WidgetTester tester,
    ) async {
      // Given
      final favorites = [
        RepoDetail(id: RepoDetailId('1'), fullName: 'Repo 1'),
        RepoDetail(id: RepoDetailId('2'), fullName: 'Repo 2'),
      ];

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: CustomScrollView(
                slivers: [FavoritesList(favorites: favorites)],
              ),
            ),
          ),
        ),
      );

      // Then
      expect(find.byIcon(Icons.star), findsNWidgets(2));
    });
  });
}
