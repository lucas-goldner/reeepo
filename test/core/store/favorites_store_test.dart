import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:reeepo/core/model/repository.dart';
import 'package:reeepo/features/favorites/store/favorites_store.dart';
import 'package:reeepo/features/repo_detail/model/repo_detail.dart';

void main() {
  group('FavoritesStore', () {
    group('set', () {
      test('Given empty store, when set is called with a repo detail, '
          'then the repo detail is stored', () {
        // Given
        final container = ProviderContainer();
        final repoDetail = RepoDetail(
          id: RepoDetailId('1'),
          repositoryUrl: 'https://github.com/RxSwiftCommunity/RxAlamofire',
          ownerName: 'RxSwiftCommunity',
          licenseName: 'MIT License',
        );

        // When
        container
            .read(favoritesStoreProvider.notifier)
            .set(RepositoryId('1'), repoDetail);

        // Then
        final state = container.read(favoritesStoreProvider);
        expect(state[RepositoryId('1')], equals(repoDetail));
      });

      test('Given store with a repo detail, when set is called with same ID, '
          'then repo detail is overwritten', () {
        // Given
        final container = ProviderContainer();
        final originalRepoDetail = RepoDetail(
          id: RepoDetailId('1'),
          repositoryUrl: 'https://github.com/RxSwiftCommunity/RxAlamofire',
          ownerName: 'RxSwiftCommunity',
          licenseName: 'MIT License',
        );
        final updatedRepoDetail = RepoDetail(
          id: RepoDetailId('1'),
          repositoryUrl: 'https://github.com/RxSwiftCommunity/RxAlamofire',
          ownerName: 'RxSwiftCommunity',
          licenseName: 'Apache License 2.0',
          starsCount: 5000,
        );
        container
            .read(favoritesStoreProvider.notifier)
            .set(RepositoryId('1'), originalRepoDetail);

        // When
        container
            .read(favoritesStoreProvider.notifier)
            .set(RepositoryId('1'), updatedRepoDetail);

        // Then
        final state = container.read(favoritesStoreProvider);
        expect(state[RepositoryId('1')], equals(updatedRepoDetail));
        expect(state.length, equals(1));
      });

      test('Given store with repo details, when set is called, '
          'then it preserves existing repo details', () {
        // Given
        final container = ProviderContainer();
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
        container
            .read(favoritesStoreProvider.notifier)
            .set(RepositoryId('1'), detail1);

        // When
        container
            .read(favoritesStoreProvider.notifier)
            .set(RepositoryId('2'), detail2);

        // Then
        final state = container.read(favoritesStoreProvider);
        expect(state.length, equals(2));
        expect(state[RepositoryId('1')], equals(detail1));
        expect(state[RepositoryId('2')], equals(detail2));
      });
    });

    group('add', () {
      test('Given empty store, when add is called with a repo detail, '
          'then the repo detail is stored', () {
        // Given
        final container = ProviderContainer();
        final repoDetail = RepoDetail(
          id: RepoDetailId('1'),
          repositoryUrl: 'https://github.com/RxSwiftCommunity/RxAlamofire',
          ownerName: 'RxSwiftCommunity',
          licenseName: 'MIT License',
        );

        // When
        container.read(favoritesStoreProvider.notifier).add(repoDetail);

        // Then
        final state = container.read(favoritesStoreProvider);
        expect(state.length, equals(1));
        expect(state[RepositoryId('1')], equals(repoDetail));
      });

      test('Given store with repo details, when add is called with more '
          'repo details, then all are stored', () {
        // Given
        final container = ProviderContainer();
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
        container
            .read(favoritesStoreProvider.notifier)
            .set(RepositoryId('1'), detail1);

        // When
        container.read(favoritesStoreProvider.notifier).add(detail2);

        // Then
        final state = container.read(favoritesStoreProvider);
        expect(state.length, equals(2));
        expect(state[RepositoryId('1')], equals(detail1));
        expect(state[RepositoryId('2')], equals(detail2));
      });

      test('Given store with repo detail, when add is called with same ID, '
          'then it is overwritten', () {
        // Given
        final container = ProviderContainer();
        final originalDetail = RepoDetail(
          id: RepoDetailId('1'),
          repositoryUrl: 'https://github.com/RxSwiftCommunity/RxAlamofire',
          ownerName: 'RxSwiftCommunity',
          licenseName: 'MIT License',
        );
        final updatedDetail = RepoDetail(
          id: RepoDetailId('1'),
          repositoryUrl: 'https://github.com/RxSwiftCommunity/RxAlamofire',
          ownerName: 'RxSwiftCommunity',
          licenseName: 'Apache License 2.0',
          starsCount: 5500,
        );
        container
            .read(favoritesStoreProvider.notifier)
            .set(RepositoryId('1'), originalDetail);

        // When
        container.read(favoritesStoreProvider.notifier).add(updatedDetail);

        // Then
        final state = container.read(favoritesStoreProvider);
        expect(state[RepositoryId('1')], equals(updatedDetail));
        expect(state.length, equals(1));
      });
    });

    group('delete', () {
      test('Given store with a repo detail, when delete is called with ID, '
          'then the repo detail is removed', () {
        // Given
        final container = ProviderContainer();
        final repoDetail = RepoDetail(
          id: RepoDetailId('1'),
          repositoryUrl: 'https://github.com/RxSwiftCommunity/RxAlamofire',
          ownerName: 'RxSwiftCommunity',
          licenseName: 'MIT License',
        );
        container
            .read(favoritesStoreProvider.notifier)
            .set(RepositoryId('1'), repoDetail);

        // When
        container
            .read(favoritesStoreProvider.notifier)
            .delete(RepositoryId('1'));

        // Then
        final state = container.read(favoritesStoreProvider);
        expect(state.isEmpty, isTrue);
      });

      test('Given store with multiple repo details, when delete is called, '
          'then only the specified repo detail is removed', () {
        // Given
        final container = ProviderContainer();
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
        container
            .read(favoritesStoreProvider.notifier)
            .set(RepositoryId('1'), detail1);
        container
            .read(favoritesStoreProvider.notifier)
            .set(RepositoryId('2'), detail2);

        // When
        container
            .read(favoritesStoreProvider.notifier)
            .delete(RepositoryId('1'));

        // Then
        final state = container.read(favoritesStoreProvider);
        expect(state.length, equals(1));
        expect(state[RepositoryId('2')], equals(detail2));
        expect(state[RepositoryId('1')], isNull);
      });

      test('Given store without repo detail, when delete is called with '
          'non-existing ID, then store remains unchanged', () {
        // Given
        final container = ProviderContainer();
        final detail = RepoDetail(
          id: RepoDetailId('1'),
          repositoryUrl: 'https://github.com/RxSwiftCommunity/RxAlamofire',
          ownerName: 'RxSwiftCommunity',
          licenseName: 'MIT License',
        );
        container
            .read(favoritesStoreProvider.notifier)
            .set(RepositoryId('1'), detail);

        // When
        container
            .read(favoritesStoreProvider.notifier)
            .delete(RepositoryId('999'));

        // Then
        final state = container.read(favoritesStoreProvider);
        expect(state.length, equals(1));
        expect(state[RepositoryId('1')], equals(detail));
      });
    });

    group('clear', () {
      test('Given store with repo details, when clear is called, '
          'then all repo details are removed', () {
        // Given
        final container = ProviderContainer();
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
        container
            .read(favoritesStoreProvider.notifier)
            .set(RepositoryId('1'), detail1);
        container
            .read(favoritesStoreProvider.notifier)
            .set(RepositoryId('2'), detail2);

        // When
        container.read(favoritesStoreProvider.notifier).clear();

        // Then
        final state = container.read(favoritesStoreProvider);
        expect(state.isEmpty, isTrue);
      });

      test('Given already empty store, when clear is called, '
          'then store remains empty', () {
        // Given
        final container = ProviderContainer();

        // When
        container.read(favoritesStoreProvider.notifier).clear();

        // Then
        final state = container.read(favoritesStoreProvider);
        expect(state.isEmpty, isTrue);
      });
    });
  });

  group('favoritesStoreProvider', () {
    test('Given initial state, then store is empty', () {
      // Given
      final container = ProviderContainer();

      // When
      final state = container.read(favoritesStoreProvider);

      // Then
      expect(state.isEmpty, isTrue);
    });

    test(
      'When repo details are added through provider, then state is updated',
      () {
        // Given
        final container = ProviderContainer();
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
        container.read(favoritesStoreProvider.notifier).add(detail1);
        container.read(favoritesStoreProvider.notifier).add(detail2);
        final state = container.read(favoritesStoreProvider);

        // Then
        expect(state.length, equals(2));
        expect(state[RepositoryId('1')], equals(detail1));
      },
    );
  });

  group('favoriteProvider', () {
    test('Given store with repo detail, when favoriteProvider is watched with '
        'ID, then repo detail is returned', () {
      // Given
      final container = ProviderContainer();
      final repoDetail = RepoDetail(
        id: RepoDetailId('1'),
        repositoryUrl: 'https://github.com/RxSwiftCommunity/RxAlamofire',
        ownerName: 'RxSwiftCommunity',
        licenseName: 'MIT License',
        licenseUrl: 'https://api.github.com/licenses/mit',
        starsCount: 5000,
      );
      container
          .read(favoritesStoreProvider.notifier)
          .set(RepositoryId('1'), repoDetail);

      // When
      final result = container.read(favoriteProvider(RepositoryId('1')));

      // Then
      expect(result, equals(repoDetail));
    });

    test('Given store without repo detail, when favoriteProvider is watched '
        'with non-existing ID, then null is returned', () {
      // Given
      final container = ProviderContainer();

      // When
      final result = container.read(favoriteProvider(RepositoryId('999')));

      // Then
      expect(result, isNull);
    });

    test(
      'Given empty store, when repo detail is added and provider is watched, '
      'then provider reflects the change',
      () {
        // Given
        final container = ProviderContainer();
        final repoDetail = RepoDetail(
          id: RepoDetailId('1'),
          repositoryUrl: 'https://github.com/RxSwiftCommunity/RxAlamofire',
          ownerName: 'RxSwiftCommunity',
          licenseName: 'MIT License',
          licenseUrl: 'https://api.github.com/licenses/mit',
        );

        // When
        container
            .read(favoritesStoreProvider.notifier)
            .set(RepositoryId('1'), repoDetail);
        final result = container.read(favoriteProvider(RepositoryId('1')));

        // Then
        expect(result, equals(repoDetail));
      },
    );
  });
}
