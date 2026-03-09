import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:reeepo/core/application/shared_preferences_provider.dart';
import 'package:reeepo/core/model/repository.dart';
import 'package:reeepo/features/favorites/facade/favorites_facade.dart';
import 'package:reeepo/features/favorites/store/favorites_store.dart';
import 'package:reeepo/features/repo_detail/model/repo_detail.dart';

import '../../../helpers/fake/fake_shared_preferences.dart';

final _refProvider = Provider((ref) => ref);

void main() {
  group('FavoritesFacade', () {
    late FakeSharedPreferences fakeSharedPreferences;
    late ProviderContainer container;

    setUp(() {
      fakeSharedPreferences = FakeSharedPreferences();
    });

    group('fetch', () {
      test('Given no saved favorites, when fetch is called, then store remains '
          'empty', () async {
        // When
        container = ProviderContainer(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(fakeSharedPreferences),
          ],
        );
        final ref = container.read(_refProvider);
        await FavoritesFacade.fetch(ref: ref);

        // Then
        final favorites = container.read(favoritesStoreProvider);
        expect(favorites.isEmpty, isTrue);
      });

      test('Given saved favorites in SharedPreferences, when fetch is called, '
          'then favorites are loaded into store', () async {
        // Given
        final repoDetail = RepoDetail(
          id: RepoDetailId('1'),
          repositoryUrl: 'https://github.com/RxSwiftCommunity/RxAlamofire',
          ownerName: 'RxSwiftCommunity',
          licenseName: 'MIT License',
        );
        final favoritesJson = jsonEncode({'1': repoDetail.toJson()});
        await fakeSharedPreferences.setString('favorites', favoritesJson);

        container = ProviderContainer(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(fakeSharedPreferences),
          ],
        );

        // When
        final ref = container.read(_refProvider);
        await FavoritesFacade.fetch(ref: ref);

        // Then
        final favorites = container.read(favoritesStoreProvider);
        expect(favorites.length, 1);
        expect(favorites[RepositoryId('1')], equals(repoDetail));
      });

      test('Given multiple saved favorites, when fetch is called, then all are '
          'loaded into store', () async {
        // Given
        final detail1 = RepoDetail(
          id: RepoDetailId('1'),
          repositoryUrl: 'https://github.com/RxSwiftCommunity/RxAlamofire',
          ownerName: 'RxSwiftCommunity',
          licenseName: 'MIT License',
        );
        final detail2 = RepoDetail(
          id: RepoDetailId('2'),
          repositoryUrl: 'https://github.com/ReactiveX/RxSwift',
          ownerName: 'ReactiveX',
          licenseName: 'MIT License',
          starsCount: 24000,
        );
        final favoritesJson = jsonEncode({
          '1': detail1.toJson(),
          '2': detail2.toJson(),
        });
        await fakeSharedPreferences.setString('favorites', favoritesJson);

        container = ProviderContainer(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(fakeSharedPreferences),
          ],
        );

        // When
        final ref = container.read(_refProvider);
        await FavoritesFacade.fetch(ref: ref);

        // Then
        final favorites = container.read(favoritesStoreProvider);
        expect(favorites.length, 2);
        expect(favorites[RepositoryId('1')], equals(detail1));
        expect(favorites[RepositoryId('2')], equals(detail2));
      });

      test(
        'Given invalid JSON in SharedPreferences, when fetch is called, then '
        'favorites store remains empty',
        () async {
          // Given
          await fakeSharedPreferences.setString('favorites', 'invalid json');

          container = ProviderContainer(
            overrides: [
              sharedPreferencesProvider.overrideWithValue(
                fakeSharedPreferences,
              ),
            ],
          );

          // When & Then - should not throw
          final ref = container.read(_refProvider);
          await FavoritesFacade.fetch(ref: ref);
          final favorites = container.read(favoritesStoreProvider);
          expect(favorites.isEmpty, isTrue);
        },
      );
    });

    group('add', () {
      test('Given a repo detail, when add is called, then favorite is stored '
          'and saved to SharedPreferences', () async {
        // Given
        container = ProviderContainer(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(fakeSharedPreferences),
          ],
        );

        final repoDetail = RepoDetail(
          id: RepoDetailId('1'),
          repositoryUrl: 'https://github.com/RxSwiftCommunity/RxAlamofire',
          ownerName: 'RxSwiftCommunity',
          licenseName: 'MIT License',
        );

        // When
        final ref = container.read(_refProvider);
        await FavoritesFacade.add(ref: ref, repoDetail: repoDetail);

        // Then
        final favorites = container.read(favoritesStoreProvider);
        expect(favorites.length, 1);
        expect(favorites[RepositoryId('1')], equals(repoDetail));

        // Check it was saved to SharedPreferences
        final saved = fakeSharedPreferences.getString('favorites');
        expect(saved, isNotNull);
        final decoded = jsonDecode(saved!) as Map<String, dynamic>;
        expect(decoded.containsKey('1'), isTrue);
      });

      test('Given existing favorites, when add is called with new favorite, '
          'then both are stored and saved', () async {
        // Given
        container = ProviderContainer(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(fakeSharedPreferences),
          ],
        );

        final detail1 = RepoDetail(
          id: RepoDetailId('1'),
          repositoryUrl: 'https://github.com/RxSwiftCommunity/RxAlamofire',
          ownerName: 'RxSwiftCommunity',
          licenseName: 'MIT License',
        );
        final detail2 = RepoDetail(
          id: RepoDetailId('2'),
          repositoryUrl: 'https://github.com/ReactiveX/RxSwift',
          ownerName: 'ReactiveX',
          licenseName: 'MIT License',
        );

        // When
        final ref = container.read(_refProvider);
        await FavoritesFacade.add(ref: ref, repoDetail: detail1);
        await FavoritesFacade.add(ref: ref, repoDetail: detail2);

        // Then
        final favorites = container.read(favoritesStoreProvider);
        expect(favorites.length, 2);
        expect(favorites[RepositoryId('1')], equals(detail1));
        expect(favorites[RepositoryId('2')], equals(detail2));

        final saved = fakeSharedPreferences.getString('favorites');
        final decoded = jsonDecode(saved!) as Map<String, dynamic>;
        expect(decoded.length, 2);
      });
    });

    group('delete', () {
      test('Given a favorite, when delete is called, then favorite is removed '
          'and saved to SharedPreferences', () async {
        // Given
        container = ProviderContainer(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(fakeSharedPreferences),
          ],
        );

        final repoDetail = RepoDetail(
          id: RepoDetailId('1'),
          repositoryUrl: 'https://github.com/RxSwiftCommunity/RxAlamofire',
          ownerName: 'RxSwiftCommunity',
          licenseName: 'MIT License',
        );
        final ref = container.read(_refProvider);
        await FavoritesFacade.add(ref: ref, repoDetail: repoDetail);
        expect(container.read(favoritesStoreProvider).length, 1);

        // When
        await FavoritesFacade.delete(ref: ref, repositoryId: RepositoryId('1'));

        // Then
        final favorites = container.read(favoritesStoreProvider);
        expect(favorites.isEmpty, isTrue);

        final saved = fakeSharedPreferences.getString('favorites');
        expect(saved, isNotNull);
        final decoded = jsonDecode(saved!) as Map<String, dynamic>;
        expect(decoded.isEmpty, isTrue);
      });

      test('Given multiple favorites, when delete is called, then only '
          'specified favorite is removed and saved', () async {
        // Given
        container = ProviderContainer(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(fakeSharedPreferences),
          ],
        );

        final detail1 = RepoDetail(
          id: RepoDetailId('1'),
          repositoryUrl: 'https://github.com/RxSwiftCommunity/RxAlamofire',
          ownerName: 'RxSwiftCommunity',
          licenseName: 'MIT License',
        );
        final detail2 = RepoDetail(
          id: RepoDetailId('2'),
          repositoryUrl: 'https://github.com/ReactiveX/RxSwift',
          ownerName: 'ReactiveX',
          licenseName: 'MIT License',
        );
        final ref = container.read(_refProvider);
        await FavoritesFacade.add(ref: ref, repoDetail: detail1);
        await FavoritesFacade.add(ref: ref, repoDetail: detail2);
        expect(container.read(favoritesStoreProvider).length, 2);

        // When
        await FavoritesFacade.delete(ref: ref, repositoryId: RepositoryId('1'));

        // Then
        final favorites = container.read(favoritesStoreProvider);
        expect(favorites.length, 1);
        expect(favorites[RepositoryId('2')], equals(detail2));
      });
    });

    group('persistence', () {
      test('Given added favorite, when fetch is called in new container, '
          'then favorite is still available', () async {
        // Given
        container = ProviderContainer(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(fakeSharedPreferences),
          ],
        );

        final repoDetail = RepoDetail(
          id: RepoDetailId('1'),
          repositoryUrl: 'https://github.com/RxSwiftCommunity/RxAlamofire',
          ownerName: 'RxSwiftCommunity',
          licenseName: 'MIT License',
          starsCount: 5000,
        );

        // Add favorite
        final ref = container.read(_refProvider);
        await FavoritesFacade.add(ref: ref, repoDetail: repoDetail);

        // Create new container with same shared preferences
        final newContainer = ProviderContainer(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(fakeSharedPreferences),
          ],
        );

        // When - fetch in new container
        final newRef = newContainer.read(_refProvider);
        await FavoritesFacade.fetch(ref: newRef);

        // Then
        final favorites = newContainer.read(favoritesStoreProvider);
        expect(favorites.length, 1);
        expect(favorites[RepositoryId('1')], equals(repoDetail));
      });
    });
  });
}
