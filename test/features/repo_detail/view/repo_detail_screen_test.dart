import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:reeepo/core/model/repository.dart';
import 'package:reeepo/core/store/favorites_store.dart';
import 'package:reeepo/core/store/repo_detail_store.dart';
import 'package:reeepo/features/repo_detail/model/repo_detail.dart';
import 'package:reeepo/features/repo_detail/view/repo_detail_screen.dart';
import 'package:reeepo/features/repo_detail/widgets/detail_item.dart';
import 'package:reeepo/features/repo_detail/widgets/repo_avatar.dart';
import 'package:reeepo/features/repo_detail/widgets/stat_card.dart';

import '../../../widget_test_helper.dart';

class _MockRepoDetailStore extends RepoDetailStore {
  _MockRepoDetailStore(this.mockRepoDetail);

  final RepoDetail mockRepoDetail;

  @override
  Map<RepoDetailId, RepoDetail> build() {
    return {mockRepoDetail.id: mockRepoDetail};
  }
}

class _MockFavoritesStore extends FavoritesStore {
  _MockFavoritesStore(this.initialFavorites);

  final Map<RepositoryId, RepoDetail> initialFavorites;

  @override
  Map<RepositoryId, RepoDetail> build() {
    return initialFavorites;
  }
}

void main() {
  group('RepoDetailScreen Widget', () {
    testWidgets('RepoDetailScreen displays repository information', (
      WidgetTester tester,
    ) async {
      // Given
      final mockRepoDetail = RepoDetail(
        id: RepoDetailId('1296269'),
        fullName: 'flutter/flutter',
        description: 'Flutter makes it easy and fast to build beautiful apps.',
        starsCount: 165000,
        forksCount: 27000,
        subscribersCount: 3200,
        language: 'Dart',
        repositoryUrl: 'https://github.com/flutter/flutter',
        ownerName: 'Flutter Team',
        ownerAvatarUrl: 'https://github.com/images/error/flutter.gif',
        licenseName: 'BSD 3-Clause',
        licenseUrl: 'https://api.github.com/licenses/bsd-3-clause',
      );

      // When
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            repoDetailStoreProvider.overrideWith(
              () => _MockRepoDetailStore(mockRepoDetail),
            ),
          ],
          child: WidgetTestHelper.buildTestApp(
            child: const MaterialApp(
              home: RepoDetailScreen(repoDetailId: '1296269'),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Then
      expect(find.text('flutter/flutter'), findsWidgets);
      expect(find.text('Flutter Team'), findsOneWidget);
      expect(find.text('About'), findsOneWidget);
      expect(find.text('Repository Stats'), findsOneWidget);
      expect(find.text('Details'), findsOneWidget);
    });

    testWidgets('RepoDetailScreen displays stats section', (
      WidgetTester tester,
    ) async {
      // Given
      final mockRepoDetail = RepoDetail(
        id: RepoDetailId('1296269'),
        fullName: 'flutter/flutter',
        description: 'Flutter framework',
        starsCount: 165000,
        forksCount: 27000,
        subscribersCount: 3200,
        language: 'Dart',
        repositoryUrl: 'https://github.com/flutter/flutter',
        ownerName: 'Flutter Team',
        ownerAvatarUrl: 'https://github.com/images/error/flutter.gif',
        licenseName: 'BSD 3-Clause',
        licenseUrl: 'https://api.github.com/licenses/bsd-3-clause',
      );

      // When
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            repoDetailStoreProvider.overrideWith(
              () => _MockRepoDetailStore(mockRepoDetail),
            ),
          ],
          child: WidgetTestHelper.buildTestApp(
            child: const MaterialApp(
              home: RepoDetailScreen(repoDetailId: '1296269'),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Then
      expect(find.byType(StatCard), findsWidgets);
      expect(find.text('Stars'), findsOneWidget);
      expect(find.text('Forks'), findsOneWidget);
      expect(find.text('Subscribers'), findsOneWidget);
    });

    testWidgets('RepoDetailScreen displays details section', (
      WidgetTester tester,
    ) async {
      // Given
      final mockRepoDetail = RepoDetail(
        id: RepoDetailId('1296269'),
        fullName: 'flutter/flutter',
        description: 'Flutter framework',
        starsCount: 165000,
        forksCount: 27000,
        subscribersCount: 3200,
        language: 'Dart',
        repositoryUrl: 'https://github.com/flutter/flutter',
        ownerName: 'Flutter Team',
        ownerAvatarUrl: 'https://github.com/images/error/flutter.gif',
        licenseName: 'BSD 3-Clause',
        licenseUrl: 'https://api.github.com/licenses/bsd-3-clause',
      );

      // When
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            repoDetailStoreProvider.overrideWith(
              () => _MockRepoDetailStore(mockRepoDetail),
            ),
          ],
          child: WidgetTestHelper.buildTestApp(
            child: const MaterialApp(
              home: RepoDetailScreen(repoDetailId: '1296269'),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Then
      expect(find.byType(DetailItem), findsWidgets);
      expect(find.text('Language'), findsOneWidget);
      expect(find.text('License'), findsOneWidget);
      expect(find.text('Dart'), findsOneWidget);
      expect(find.text('BSD 3-Clause'), findsOneWidget);
    });

    testWidgets('RepoDetailScreen has back button in header', (
      WidgetTester tester,
    ) async {
      // Given
      final mockRepoDetail = RepoDetail(
        id: RepoDetailId('1296269'),
        fullName: 'flutter/flutter',
        description: 'Flutter framework',
        starsCount: 165000,
        forksCount: 27000,
        subscribersCount: 3200,
        language: 'Dart',
        repositoryUrl: 'https://github.com/flutter/flutter',
        ownerName: 'Flutter Team',
        ownerAvatarUrl: 'https://github.com/images/error/flutter.gif',
        licenseName: 'BSD 3-Clause',
        licenseUrl: 'https://api.github.com/licenses/bsd-3-clause',
      );

      // When
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            repoDetailStoreProvider.overrideWith(
              () => _MockRepoDetailStore(mockRepoDetail),
            ),
          ],
          child: WidgetTestHelper.buildTestApp(
            child: const MaterialApp(
              home: RepoDetailScreen(repoDetailId: '1296269'),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Then
      expect(find.byIcon(Icons.arrow_back), findsOneWidget);
    });

    testWidgets('RepoDetailScreen has star button in header', (
      WidgetTester tester,
    ) async {
      // Given
      final mockRepoDetail = RepoDetail(
        id: RepoDetailId('1296269'),
        fullName: 'flutter/flutter',
        description: 'Flutter framework',
        starsCount: 165000,
        forksCount: 27000,
        subscribersCount: 3200,
        language: 'Dart',
        repositoryUrl: 'https://github.com/flutter/flutter',
        ownerName: 'Flutter Team',
        ownerAvatarUrl: 'https://github.com/images/error/flutter.gif',
        licenseName: 'BSD 3-Clause',
        licenseUrl: 'https://api.github.com/licenses/bsd-3-clause',
      );

      // When
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            repoDetailStoreProvider.overrideWith(
              () => _MockRepoDetailStore(mockRepoDetail),
            ),
          ],
          child: WidgetTestHelper.buildTestApp(
            child: const MaterialApp(
              home: RepoDetailScreen(repoDetailId: '1296269'),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Then
      expect(find.byIcon(Icons.star_outline), findsOneWidget);
    });

    testWidgets('RepoDetailScreen displays RepoAvatar widget', (
      WidgetTester tester,
    ) async {
      // Given
      final mockRepoDetail = RepoDetail(
        id: RepoDetailId('1296269'),
        fullName: 'flutter/flutter',
        description: 'Flutter framework',
        starsCount: 165000,
        forksCount: 27000,
        subscribersCount: 3200,
        language: 'Dart',
        repositoryUrl: 'https://github.com/flutter/flutter',
        ownerName: 'Flutter Team',
        ownerAvatarUrl: 'https://github.com/images/error/flutter.gif',
        licenseName: 'BSD 3-Clause',
        licenseUrl: 'https://api.github.com/licenses/bsd-3-clause',
      );

      // When
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            repoDetailStoreProvider.overrideWith(
              () => _MockRepoDetailStore(mockRepoDetail),
            ),
          ],
          child: WidgetTestHelper.buildTestApp(
            child: const MaterialApp(
              home: RepoDetailScreen(repoDetailId: '1296269'),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Then
      expect(find.byType(RepoAvatar), findsOneWidget);
    });

    testWidgets('RepoDetailScreen displays filled star when favorited', (
      WidgetTester tester,
    ) async {
      // Given
      final mockRepoDetail = RepoDetail(
        id: RepoDetailId('1296269'),
        fullName: 'flutter/flutter',
        description: 'Flutter framework',
        starsCount: 165000,
        forksCount: 27000,
        subscribersCount: 3200,
        language: 'Dart',
        repositoryUrl: 'https://github.com/flutter/flutter',
        ownerName: 'Flutter Team',
        ownerAvatarUrl: 'https://github.com/images/error/flutter.gif',
        licenseName: 'BSD 3-Clause',
        licenseUrl: 'https://api.github.com/licenses/bsd-3-clause',
      );

      // When
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            repoDetailStoreProvider.overrideWith(
              () => _MockRepoDetailStore(mockRepoDetail),
            ),
            favoritesStoreProvider.overrideWith(
              () => _MockFavoritesStore(
                {RepositoryId(mockRepoDetail.id.value): mockRepoDetail},
              ),
            ),
          ],
          child: WidgetTestHelper.buildTestApp(
            child: const MaterialApp(
              home: RepoDetailScreen(repoDetailId: '1296269'),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Then - should have filled star (from both stats section and favorite
      // button in header)
      expect(find.byIcon(Icons.star), findsWidgets);
      expect(find.byIcon(Icons.star_outline), findsNothing);
    });

    testWidgets('RepoDetailScreen displays outline star when not favorited', (
      WidgetTester tester,
    ) async {
      // Given
      final mockRepoDetail = RepoDetail(
        id: RepoDetailId('1296269'),
        fullName: 'flutter/flutter',
        description: 'Flutter framework',
        starsCount: 165000,
        forksCount: 27000,
        subscribersCount: 3200,
        language: 'Dart',
        repositoryUrl: 'https://github.com/flutter/flutter',
        ownerName: 'Flutter Team',
        ownerAvatarUrl: 'https://github.com/images/error/flutter.gif',
        licenseName: 'BSD 3-Clause',
        licenseUrl: 'https://api.github.com/licenses/bsd-3-clause',
      );

      // When
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            repoDetailStoreProvider.overrideWith(
              () => _MockRepoDetailStore(mockRepoDetail),
            ),
            favoritesStoreProvider.overrideWith(
              () => _MockFavoritesStore({}),
            ),
          ],
          child: WidgetTestHelper.buildTestApp(
            child: const MaterialApp(
              home: RepoDetailScreen(repoDetailId: '1296269'),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Then - should have outline star only in favorite button, filled star
      // from stats section
      expect(find.byIcon(Icons.star_outline), findsOneWidget);
      expect(find.byIcon(Icons.star), findsOneWidget);
    });
  });
}
