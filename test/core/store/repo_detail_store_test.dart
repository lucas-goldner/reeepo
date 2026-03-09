import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:reeepo/features/repo_detail/model/repo_detail.dart';
import 'package:reeepo/features/repo_detail/store/repo_detail_store.dart';

void main() {
  group('RepoDetailStore', () {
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
          licenseUrl: 'https://api.github.com/licenses/mit',
        );

        // When
        container.read(repoDetailStoreProvider.notifier).set(repoDetail);

        // Then
        final state = container.read(repoDetailStoreProvider);
        expect(state[RepoDetailId('1')], equals(repoDetail));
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
          licenseUrl: 'https://api.github.com/licenses/mit',
        );
        final updatedRepoDetail = RepoDetail(
          id: RepoDetailId('1'),
          repositoryUrl: 'https://github.com/RxSwiftCommunity/RxAlamofire',
          ownerName: 'RxSwiftCommunity',
          licenseName: 'Apache License 2.0',
          licenseUrl: 'https://api.github.com/licenses/apache-2.0',
          starsCount: 5000,
        );
        container
            .read(repoDetailStoreProvider.notifier)
            .set(originalRepoDetail);

        // When
        container.read(repoDetailStoreProvider.notifier).set(updatedRepoDetail);

        // Then
        final state = container.read(repoDetailStoreProvider);
        expect(state[RepoDetailId('1')], equals(updatedRepoDetail));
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
        container.read(repoDetailStoreProvider.notifier).set(detail1);

        // When
        container.read(repoDetailStoreProvider.notifier).set(detail2);

        // Then
        final state = container.read(repoDetailStoreProvider);
        expect(state.length, equals(2));
        expect(state[RepoDetailId('1')], equals(detail1));
        expect(state[RepoDetailId('2')], equals(detail2));
      });
    });

    group('add', () {
      test('Given empty store, when add is called with list of repo details, '
          'then all repo details are stored', () {
        // Given
        final container = ProviderContainer();
        final repoDetails = [
          RepoDetail(
            id: RepoDetailId('1'),
            repositoryUrl: 'https://github.com/RxSwiftCommunity/RxAlamofire',
            ownerName: 'RxSwiftCommunity',
            licenseName: 'MIT License',
          ),
          RepoDetail(
            id: RepoDetailId('2'),
            repositoryUrl: 'https://github.com/ReactiveX/RxSwift',
            ownerName: 'ReactiveX',
            licenseName: 'MIT License',
            starsCount: 24000,
          ),
          RepoDetail(
            id: RepoDetailId('3'),
            repositoryUrl: 'https://github.com/uber/RxBinding',
            ownerName: 'Uber',
            licenseName: 'Apache License 2.0',
            starsCount: 9700,
          ),
        ];

        // When
        container.read(repoDetailStoreProvider.notifier).add(repoDetails);

        // Then
        final state = container.read(repoDetailStoreProvider);
        expect(state.length, equals(3));
        for (final detail in repoDetails) {
          expect(state[detail.id], equals(detail));
        }
      });

      test(
        'Given empty list, when add is called, then store remains empty',
        () {
          // Given
          final container = ProviderContainer();

          // When
          container.read(repoDetailStoreProvider.notifier).add([]);

          // Then
          final state = container.read(repoDetailStoreProvider);
          expect(state.isEmpty, isTrue);
        },
      );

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
        container.read(repoDetailStoreProvider.notifier).set(detail1);

        final newRepoDetails = [
          RepoDetail(
            id: RepoDetailId('2'),
            repositoryUrl: 'https://github.com/ReactiveX/RxSwift',
            ownerName: 'ReactiveX',
            licenseName: 'MIT License',
          ),
          RepoDetail(
            id: RepoDetailId('3'),
            repositoryUrl: 'https://github.com/uber/RxBinding',
            ownerName: 'Uber',
            licenseName: 'Apache License 2.0',
          ),
        ];

        // When
        container.read(repoDetailStoreProvider.notifier).add(newRepoDetails);

        // Then
        final state = container.read(repoDetailStoreProvider);
        expect(state.length, equals(3));
        expect(state[RepoDetailId('1')], equals(detail1));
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
        container.read(repoDetailStoreProvider.notifier).set(originalDetail);

        // When
        container.read(repoDetailStoreProvider.notifier).add([updatedDetail]);

        // Then
        final state = container.read(repoDetailStoreProvider);
        expect(state[RepoDetailId('1')], equals(updatedDetail));
        expect(state.length, equals(1));
      });
    });

    group('clear', () {
      test('Given store with repo details, when clear is called, '
          'then all repo details are removed', () {
        // Given
        final container = ProviderContainer();
        final repoDetails = [
          RepoDetail(
            id: RepoDetailId('1'),
            repositoryUrl: 'https://github.com/RxSwiftCommunity/RxAlamofire',
            ownerName: 'RxSwiftCommunity',
            licenseName: 'MIT License',
          ),
          RepoDetail(
            id: RepoDetailId('2'),
            repositoryUrl: 'https://github.com/ReactiveX/RxSwift',
            ownerName: 'ReactiveX',
            licenseName: 'MIT License',
          ),
        ];
        container.read(repoDetailStoreProvider.notifier).add(repoDetails);

        // When
        container.read(repoDetailStoreProvider.notifier).clear();

        // Then
        final state = container.read(repoDetailStoreProvider);
        expect(state.isEmpty, isTrue);
      });

      test('Given already empty store, when clear is called, '
          'then store remains empty', () {
        // Given
        final container = ProviderContainer();

        // When
        container.read(repoDetailStoreProvider.notifier).clear();

        // Then
        final state = container.read(repoDetailStoreProvider);
        expect(state.isEmpty, isTrue);
      });
    });
  });

  group('repoDetailStoreProvider', () {
    test('Given initial state, then store is empty', () {
      // Given
      final container = ProviderContainer();

      // When
      final state = container.read(repoDetailStoreProvider);

      // Then
      expect(state.isEmpty, isTrue);
    });

    test(
      'When repo details are added through provider, then state is updated',
      () {
        // Given
        final container = ProviderContainer();
        final repoDetails = [
          RepoDetail(
            id: RepoDetailId('1'),
            repositoryUrl: 'https://github.com/RxSwiftCommunity/RxAlamofire',
            ownerName: 'RxSwiftCommunity',
            licenseName: 'MIT License',
          ),
          RepoDetail(
            id: RepoDetailId('2'),
            repositoryUrl: 'https://github.com/ReactiveX/RxSwift',
            ownerName: 'ReactiveX',
            licenseName: 'MIT License',
          ),
        ];

        // When
        container.read(repoDetailStoreProvider.notifier).add(repoDetails);
        final state = container.read(repoDetailStoreProvider);

        // Then
        expect(state.length, equals(2));
        expect(state[RepoDetailId('1')], equals(repoDetails[0]));
      },
    );
  });

  group('repoDetailProvider', () {
    test(
      'Given store with repo detail, when repoDetailProvider is watched with '
      'ID, then repo detail is returned',
      () {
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
        container.read(repoDetailStoreProvider.notifier).set(repoDetail);

        // When
        final result = container.read(repoDetailProvider(RepoDetailId('1')));

        // Then
        expect(result, equals(repoDetail));
      },
    );

    test('Given store without repo detail, when repoDetailProvider is watched '
        'with non-existing ID, then null is returned', () {
      // Given
      final container = ProviderContainer();

      // When
      final result = container.read(repoDetailProvider(RepoDetailId('999')));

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
        container.read(repoDetailStoreProvider.notifier).set(repoDetail);
        final result = container.read(repoDetailProvider(RepoDetailId('1')));

        // Then
        expect(result, equals(repoDetail));
      },
    );
  });
}
