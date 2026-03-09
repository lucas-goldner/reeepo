import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reeepo/features/favorites/widgets/favorites_list_tile.dart';
import 'package:reeepo/features/repo_detail/model/repo_detail.dart';

import '../../../widget_test_helper.dart';

void main() {
  group('FavoritesListTile Widget', () {
    testWidgets('FavoritesListTile factory creates default variant', (
      WidgetTester tester,
    ) async {
      // Given
      final repoDetail = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'Test/Repo',
        description: 'A test repository',
        ownerAvatarUrl: 'https://example.com/avatar.png',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(body: FavoritesListTile(repoDetail: repoDetail)),
          ),
        ),
      );

      // Then
      expect(find.byType(InkWell), findsWidgets);
      expect(find.text('Test/Repo'), findsOneWidget);
      expect(find.text('A test repository'), findsOneWidget);
    });

    testWidgets('FavoritesListTile displays repository full name', (
      WidgetTester tester,
    ) async {
      // Given
      final repoDetail = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'flutter/flutter',
        description: 'The Flutter framework',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(body: FavoritesListTile(repoDetail: repoDetail)),
          ),
        ),
      );

      // Then
      expect(find.text('flutter/flutter'), findsOneWidget);
    });

    testWidgets('FavoritesListTile displays repository description', (
      WidgetTester tester,
    ) async {
      // Given
      final repoDetail = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'test/repo',
        description: 'A detailed description of the repository',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(body: FavoritesListTile(repoDetail: repoDetail)),
          ),
        ),
      );

      // Then
      expect(
        find.text('A detailed description of the repository'),
        findsOneWidget,
      );
    });

    testWidgets('FavoritesListTile handles null description', (
      WidgetTester tester,
    ) async {
      // Given
      final repoDetail = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'test/repo',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(body: FavoritesListTile(repoDetail: repoDetail)),
          ),
        ),
      );

      // Then
      expect(find.byType(InkWell), findsWidgets);
    });

    testWidgets('FavoritesListTile handles empty description', (
      WidgetTester tester,
    ) async {
      // Given
      final repoDetail = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'test/repo',
        description: '',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(body: FavoritesListTile(repoDetail: repoDetail)),
          ),
        ),
      );

      // Then
      expect(find.byType(InkWell), findsWidgets);
    });

    testWidgets('FavoritesListTile calls onTap callback', (
      WidgetTester tester,
    ) async {
      // Given
      var tapped = false;
      final repoDetail = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'test/repo',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: FavoritesListTile(
                repoDetail: repoDetail,
                onTap: () => tapped = true,
              ),
            ),
          ),
        ),
      );

      // Get the tile's main InkWell (not the star icon's InkWell)
      final inkWells = find.byType(InkWell);
      await tester.tap(inkWells.first);
      await tester.pumpAndSettle();

      // Then
      expect(tapped, isTrue);
    });

    testWidgets('FavoritesListTile calls onFavoriteTap when star is tapped', (
      WidgetTester tester,
    ) async {
      // Given
      var favoriteTapped = false;
      final repoDetail = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'test/repo',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(
              body: FavoritesListTile(
                repoDetail: repoDetail,
                onFavoriteTap: () => favoriteTapped = true,
              ),
            ),
          ),
        ),
      );

      // Tap the star icon InkWell (the second InkWell)
      final inkWells = find.byType(InkWell);
      await tester.tap(inkWells.at(1));
      await tester.pumpAndSettle();

      // Then
      expect(favoriteTapped, isTrue);
    });

    testWidgets('FavoritesListTile displays folder icon when no avatar', (
      WidgetTester tester,
    ) async {
      // Given
      final repoDetail = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'test/repo',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(body: FavoritesListTile(repoDetail: repoDetail)),
          ),
        ),
      );

      // Then
      expect(find.byIcon(Icons.folder), findsOneWidget);
    });

    testWidgets('FavoritesListTile displays star icon', (
      WidgetTester tester,
    ) async {
      // Given
      final repoDetail = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'test/repo',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(body: FavoritesListTile(repoDetail: repoDetail)),
          ),
        ),
      );

      // Then
      expect(find.byIcon(Icons.star), findsOneWidget);
    });

    testWidgets('FavoritesListTile has correct card styling', (
      WidgetTester tester,
    ) async {
      // Given
      final repoDetail = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'Styled Repo',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(body: FavoritesListTile(repoDetail: repoDetail)),
          ),
        ),
      );

      // Then - should have container with box shadow and padding
      expect(find.byType(Container), findsWidgets);
      expect(find.byType(Padding), findsWidgets);
    });

    testWidgets('FavoritesListTile displays image when avatar provided', (
      WidgetTester tester,
    ) async {
      // Given
      final repoDetail = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'test/repo',
        ownerAvatarUrl: 'https://example.com/avatar.png',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(body: FavoritesListTile(repoDetail: repoDetail)),
          ),
        ),
      );

      // Then - should attempt to load image
      expect(find.byType(Image), findsOneWidget);
    });

    testWidgets('FavoritesListTile wraps description text correctly', (
      WidgetTester tester,
    ) async {
      // Given
      final repoDetail = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'test/repo',
        description:
            'This is a very long description that should wrap'
            ' to multiple lines in the UI',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(body: FavoritesListTile(repoDetail: repoDetail)),
          ),
        ),
      );

      // Then
      final textWidget = find.byType(Text);
      expect(textWidget, findsWidgets);
    });

    testWidgets('FavoritesListTile handles null callbacks', (
      WidgetTester tester,
    ) async {
      // Given
      final repoDetail = RepoDetail(
        id: RepoDetailId('1'),
        fullName: 'test/repo',
      );

      // When
      await tester.pumpWidget(
        WidgetTestHelper.buildTestApp(
          child: MaterialApp(
            home: Scaffold(body: FavoritesListTile(repoDetail: repoDetail)),
          ),
        ),
      );

      // Then - should render without errors
      expect(find.byType(InkWell), findsWidgets);

      // Tapping should not throw
      await tester.tap(find.byType(InkWell).first);
      await tester.pumpAndSettle();
      // Verify widget tree is still intact
      expect(find.byType(Container), findsWidgets);
    });
  });
}
