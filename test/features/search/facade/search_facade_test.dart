import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:http/http.dart' as http;

import 'package:reeepo/core/application/api_client_provider.dart';
import 'package:reeepo/core/http/client/api_client_impl.dart';
import 'package:reeepo/core/model/repository.dart';
import 'package:reeepo/core/store/repositories_store.dart';
import 'package:reeepo/features/search/viewmodel/search_view_model.dart';
import '../../../helpers/fake/fake_http_client.dart';

void main() {
  group('SearchFacade', () {
    late ProviderContainer container;
    late FakeHttpClient fakeHttpClient;

    setUp(() {
      fakeHttpClient = FakeHttpClient(responses: []);
      container = ProviderContainer(
        overrides: [
          apiClientProvider.overrideWithValue(
            ApiClientImpl(
              httpClient: fakeHttpClient,
              baseUrl: 'https://api.github.com',
            ),
          ),
        ],
      );
    });

    test(
      'Given a search query, when search is called, '
      'then fetches repositories from API and stores them',
      () async {
        // Given
        const responseJson = '''
{
  "total_count": 1,
  "incomplete_results": false,
  "items": [
    {
      "id": 123,
      "name": "Flutter App",
      "description": "A great Flutter app",
      "owner": {
        "login": "johndoe",
        "avatar_url": "https://avatars.githubusercontent.com/u/123"
      }
    }
  ]
}''';
        fakeHttpClient.responses.add(http.Response(responseJson, 200));
        final viewModel = container.read(searchViewModelProvider.notifier);

        // When
        await viewModel.search(query: 'flutter');

        // Then
        final repositories = container.read(repositoriesStoreProvider);
        expect(repositories.length, 1);
        expect(repositories.values.first.name, 'Flutter App');
        expect(repositories.values.first.owner, 'johndoe');
      },
    );

    test(
      'Given a search query, when search is called, '
      'then maps GitHub API fields to Repository model correctly',
      () async {
        // Given
        const responseJson = '''
{
  "total_count": 1,
  "incomplete_results": false,
  "items": [
    {
      "id": 456,
      "name": "TestRepo",
      "description": "Test Description",
      "owner": {
        "login": "testuser",
        "avatar_url": "https://example.com/avatar.jpg"
      }
    }
  ]
}''';
        fakeHttpClient.responses.add(http.Response(responseJson, 200));
        final viewModel = container.read(searchViewModelProvider.notifier);

        // When
        await viewModel.search(query: 'test');

        // Then
        final repositories = container.read(repositoriesStoreProvider);
        final repo = repositories.values.first;
        expect(repo.id.value, '456');
        expect(repo.name, 'TestRepo');
        expect(repo.description, 'Test Description');
        expect(repo.owner, 'testuser');
        expect(repo.thumbnailUrl, 'https://example.com/avatar.jpg');
      },
    );

    test(
      'Given empty search results, when search is called, '
      'then stores empty list',
      () async {
        // Given
        const responseJson = '''
{
  "total_count": 0,
  "incomplete_results": false,
  "items": []
}''';
        fakeHttpClient.responses.add(http.Response(responseJson, 200));
        final viewModel = container.read(searchViewModelProvider.notifier);

        // When
        await viewModel.search(query: 'nonexistent');

        // Then
        final repositories = container.read(repositoriesStoreProvider);
        expect(repositories.isEmpty, true);
      },
    );

    test(
      'Given multiple search results, when search is called, '
      'then stores all repositories',
      () async {
        // Given
        const responseJson = '''
{
  "total_count": 3,
  "incomplete_results": false,
  "items": [
    {
      "id": 1,
      "name": "Repo1",
      "owner": {
        "login": "user1",
        "avatar_url": "https://example.com/1.jpg"
      }
    },
    {
      "id": 2,
      "name": "Repo2",
      "owner": {
        "login": "user2",
        "avatar_url": "https://example.com/2.jpg"
      }
    },
    {
      "id": 3,
      "name": "Repo3",
      "owner": {
        "login": "user3",
        "avatar_url": "https://example.com/3.jpg"
      }
    }
  ]
}''';
        fakeHttpClient.responses.add(http.Response(responseJson, 200));
        final viewModel = container.read(searchViewModelProvider.notifier);

        // When
        await viewModel.search(query: 'repo');

        // Then
        final repositories = container.read(repositoriesStoreProvider);
        expect(repositories.length, 3);
        expect(
          repositories.values.map((r) => r.name).toList(),
          ['Repo1', 'Repo2', 'Repo3'],
        );
      },
    );

    test(
      'Given previous search results, when new search is called, '
      'then clears store before adding new results',
      () async {
        // Given - Add initial repositories
        container.read(repositoriesStoreProvider.notifier).add([
          Repository(
            id: RepositoryId('999'),
            name: 'OldRepo',
          ),
        ]);
        var repositories = container.read(repositoriesStoreProvider);
        expect(repositories.length, 1);

        // When - Search for new query
        const responseJson = '''
{
  "total_count": 1,
  "incomplete_results": false,
  "items": [
    {
      "id": 100,
      "name": "NewRepo",
      "owner": {
        "login": "newuser",
        "avatar_url": "https://example.com/new.jpg"
      }
    }
  ]
}''';
        fakeHttpClient.responses.add(http.Response(responseJson, 200));
        final viewModel = container.read(searchViewModelProvider.notifier);
        await viewModel.search(query: 'new');

        // Then
        repositories = container.read(repositoriesStoreProvider);
        expect(repositories.length, 1);
        expect(repositories.values.first.name, 'NewRepo');
        expect(repositories.values.first.id.value, '100');
      },
    );

    test(
      'Given a search with null description, when search is called, '
      'then handles null fields gracefully',
      () async {
        // Given
        const responseJson = '''
{
  "total_count": 1,
  "incomplete_results": false,
  "items": [
    {
      "id": 789,
      "name": "NoDescriptionRepo",
      "description": null,
      "owner": {"login": "user", "avatar_url": null}
    }
  ]
}''';
        fakeHttpClient.responses.add(http.Response(responseJson, 200));
        final viewModel = container.read(searchViewModelProvider.notifier);

        // When
        await viewModel.search(query: 'test');

        // Then
        final repositories = container.read(repositoriesStoreProvider);
        final repo = repositories.values.first;
        expect(repo.name, 'NoDescriptionRepo');
        expect(repo.description, null);
        expect(repo.thumbnailUrl, null);
      },
    );

    test(
      'Given successful API response, when search is called, '
      'then API client is invoked once',
      () async {
        // Given
        const responseJson = '''
{
  "total_count": 0,
  "incomplete_results": false,
  "items": []
}''';
        fakeHttpClient.responses.add(http.Response(responseJson, 200));
        final viewModel = container.read(searchViewModelProvider.notifier);

        // When
        await viewModel.search(query: 'test');

        // Then
        expect(fakeHttpClient.callCount, 1);
      },
    );
  });
}
