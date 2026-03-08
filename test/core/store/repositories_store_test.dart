import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:reeepo/core/model/repository.dart';
import 'package:reeepo/core/store/repositories_store.dart';

void main() {
  group('RepositoriesStore', () {
    group('set', () {
      test(
        'Given empty store, when set is called with a repository, '
        'then the repository is stored',
        () {
          // Given
          final container = ProviderContainer();
          final repository = Repository(
            id: RepositoryId('1'),
            name: 'Test Repo',
            owner: 'testuser',
          );

          // When
          container.read(repositoriesStoreProvider.notifier).set(repository);

          // Then
          final state = container.read(repositoriesStoreProvider);
          expect(state[RepositoryId('1')], equals(repository));
        },
      );

      test(
        'Given store with a repository, when set is called with same ID, '
        'then repository is overwritten',
        () {
          // Given
          final container = ProviderContainer();
          final originalRepository = Repository(
            id: RepositoryId('1'),
            name: 'Original Repo',
            owner: 'testuser',
          );
          final updatedRepository = Repository(
            id: RepositoryId('1'),
            name: 'Updated Repo',
            owner: 'testuser',
          );
          container.read(repositoriesStoreProvider.notifier)
              .set(originalRepository);

          // When
          container.read(repositoriesStoreProvider.notifier)
              .set(updatedRepository);

          // Then
          final state = container.read(repositoriesStoreProvider);
          expect(state[RepositoryId('1')], equals(updatedRepository));
          expect(state.length, equals(1));
        },
      );

      test(
        'Given store with repositories, when set is called, '
        'then it preserves existing repositories',
        () {
          // Given
          final container = ProviderContainer();
          final repo1 = Repository(
            id: RepositoryId('1'),
            name: 'Repo 1',
            owner: 'testuser',
          );
          final repo2 = Repository(
            id: RepositoryId('2'),
            name: 'Repo 2',
            owner: 'testuser',
          );
          container.read(repositoriesStoreProvider.notifier).set(repo1);

          // When
          container.read(repositoriesStoreProvider.notifier).set(repo2);

          // Then
          final state = container.read(repositoriesStoreProvider);
          expect(state.length, equals(2));
          expect(state[RepositoryId('1')], equals(repo1));
          expect(state[RepositoryId('2')], equals(repo2));
        },
      );
    });

    group('add', () {
      test(
        'Given empty store, when add is called with list of repositories, '
        'then all repositories are stored',
        () {
          // Given
          final container = ProviderContainer();
          final repositories = [
            Repository(
              id: RepositoryId('1'),
              name: 'Repo 1',
              owner: 'user',
            ),
            Repository(
              id: RepositoryId('2'),
              name: 'Repo 2',
              owner: 'user',
            ),
            Repository(
              id: RepositoryId('3'),
              name: 'Repo 3',
              owner: 'user',
            ),
          ];

          // When
          container.read(repositoriesStoreProvider.notifier).add(repositories);

          // Then
          final state = container.read(repositoriesStoreProvider);
          expect(state.length, equals(3));
          for (final repo in repositories) {
            expect(state[repo.id], equals(repo));
          }
        },
      );

      test(
        'Given empty list, when add is called, then store remains empty',
        () {
          // Given
          final container = ProviderContainer();

          // When
          container.read(repositoriesStoreProvider.notifier).add([]);

          // Then
          final state = container.read(repositoriesStoreProvider);
          expect(state.isEmpty, isTrue);
        },
      );

      test(
        'Given store with repositories, when add is called with more '
        'repositories, then all are stored',
        () {
          // Given
          final container = ProviderContainer();
          final repo1 = Repository(
            id: RepositoryId('1'),
            name: 'Repo 1',
            owner: 'user',
          );
          container.read(repositoriesStoreProvider.notifier).set(repo1);

          final newRepositories = [
            Repository(id: RepositoryId('2'), name: 'Repo 2', owner: 'user'),
            Repository(id: RepositoryId('3'), name: 'Repo 3', owner: 'user'),
          ];

          // When
          container.read(repositoriesStoreProvider.notifier)
              .add(newRepositories);

          // Then
          final state = container.read(repositoriesStoreProvider);
          expect(state.length, equals(3));
          expect(state[RepositoryId('1')], equals(repo1));
        },
      );

      test(
        'Given store with repository, when add is called with same ID, '
        'then it is overwritten',
        () {
          // Given
          final container = ProviderContainer();
          final originalRepo = Repository(
            id: RepositoryId('1'),
            name: 'Original',
            owner: 'user',
          );
          final updatedRepo = Repository(
            id: RepositoryId('1'),
            name: 'Updated',
            owner: 'user',
          );
          container.read(repositoriesStoreProvider.notifier)
              .set(originalRepo);

          // When
          container.read(repositoriesStoreProvider.notifier).add([updatedRepo]);

          // Then
          final state = container.read(repositoriesStoreProvider);
          expect(state[RepositoryId('1')], equals(updatedRepo));
          expect(state.length, equals(1));
        },
      );
    });

    group('clear', () {
      test(
        'Given store with repositories, when clear is called, '
        'then all repositories are removed',
        () {
          // Given
          final container = ProviderContainer();
          final repositories = [
            Repository(id: RepositoryId('1'), name: 'Repo 1', owner: 'user'),
            Repository(id: RepositoryId('2'), name: 'Repo 2', owner: 'user'),
          ];
          container.read(repositoriesStoreProvider.notifier).add(repositories);

          // When
          container.read(repositoriesStoreProvider.notifier).clear();

          // Then
          final state = container.read(repositoriesStoreProvider);
          expect(state.isEmpty, isTrue);
        },
      );

      test(
        'Given already empty store, when clear is called, '
        'then store remains empty',
        () {
          // Given
          final container = ProviderContainer();

          // When
          container.read(repositoriesStoreProvider.notifier).clear();

          // Then
          final state = container.read(repositoriesStoreProvider);
          expect(state.isEmpty, isTrue);
        },
      );
    });
  });

  group('repositoriesStoreProvider', () {
    test('Given initial state, then store is empty', () {
      // Given
      final container = ProviderContainer();

      // When
      final state = container.read(repositoriesStoreProvider);

      // Then
      expect(state.isEmpty, isTrue);
    });

    test(
      'When repositories are added through provider, then state is updated',
      () {
        // Given
        final container = ProviderContainer();
        final repositories = [
          Repository(id: RepositoryId('1'), name: 'Repo 1', owner: 'user'),
          Repository(id: RepositoryId('2'), name: 'Repo 2', owner: 'user'),
        ];

        // When
        container.read(repositoriesStoreProvider.notifier).add(repositories);
        final state = container.read(repositoriesStoreProvider);

        // Then
        expect(state.length, equals(2));
        expect(state[RepositoryId('1')], equals(repositories[0]));
      },
    );
  });

  group('repositoryProvider', () {
    test(
      'Given store with repository, when repositoryProvider is watched with '
      'ID, then repository is returned',
      () {
        // Given
        final container = ProviderContainer();
        final repository = Repository(
          id: RepositoryId('1'),
          name: 'Test Repo',
          owner: 'testuser',
        );
        container.read(repositoriesStoreProvider.notifier).set(repository);

        // When
        final result = container.read(repositoryProvider(RepositoryId('1')));

        // Then
        expect(result, equals(repository));
      },
    );

    test(
      'Given store without repository, when repositoryProvider is watched '
      'with non-existing ID, then null is returned',
      () {
        // Given
        final container = ProviderContainer();

        // When
        final result = container.read(repositoryProvider(RepositoryId('999')));

        // Then
        expect(result, isNull);
      },
    );

    test(
      'Given empty store, when repository is added and provider is watched, '
      'then provider reflects the change',
      () {
        // Given
        final container = ProviderContainer();
        final repository = Repository(
          id: RepositoryId('1'),
          name: 'Test Repo',
          owner: 'testuser',
        );

        // When
        container.read(repositoriesStoreProvider.notifier).set(repository);
        final result = container.read(repositoryProvider(RepositoryId('1')));

        // Then
        expect(result, equals(repository));
      },
    );
  });
}
