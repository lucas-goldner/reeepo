import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:http/http.dart' as http;

import 'package:reeepo/core/application/api_client_provider.dart';
import 'package:reeepo/core/http/client/api_client_impl.dart';
import 'package:reeepo/core/store/repo_detail_store.dart';
import 'package:reeepo/features/repo_detail/facade/repo_detail_facade.dart';
import 'package:reeepo/features/repo_detail/model/repo_detail.dart';
import '../../../helpers/fake/fake_http_client.dart';

// Test helper provider to call the facade
final _testFetchRepoDetailProvider =
    FutureProvider.family<void, (String, String)>((ref, params) async {
  final (owner, repo) = params;
  await RepoDetailFacade.fetchRepoDetail(
    ref: ref,
    owner: owner,
    repo: repo,
  );
});

void main() {
  group('RepoDetailFacade', () {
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
      'Given owner and repo name, when fetchRepoDetail is called, '
      'then fetches repository from API and stores it',
      () async {
        // Given
        const responseJson = '''
{
  "id": 1296269,
  "name": "Hello-World",
  "full_name": "octocat/Hello-World",
  "description": "This your first repo!",
  "stargazers_count": 80,
  "forks_count": 9,
  "subscribers_count": 42,
  "language": "Dart",
  "html_url": "https://github.com/octocat/Hello-World",
  "owner": {
    "login": "octocat",
    "avatar_url": "https://github.com/images/error/octocat_happy.gif"
  },
  "license": {
    "key": "mit",
    "name": "MIT License",
    "url": "https://api.github.com/licenses/mit"
  }
}''';
        fakeHttpClient.responses.add(http.Response(responseJson, 200));

        // When
        await container.read(
          _testFetchRepoDetailProvider(('octocat', 'Hello-World')).future,
        );

        // Then
        final repoDetails = container.read(repoDetailStoreProvider);
        expect(repoDetails.length, 1);
        final repoDetail = repoDetails.values.first;
        expect(repoDetail.fullName, 'octocat/Hello-World');
        expect(repoDetail.ownerName, 'octocat');
        expect(repoDetail.starsCount, 80);
      },
    );

    test(
      'Given owner and repo name, when fetchRepoDetail is called, '
      'then maps GitHub API fields to RepoDetail model correctly',
      () async {
        // Given
        const responseJson = '''
{
  "id": 456,
  "name": "TestRepo",
  "full_name": "testuser/TestRepo",
  "description": "Test Description",
  "stargazers_count": 100,
  "forks_count": 25,
  "subscribers_count": 15,
  "language": "Rust",
  "html_url": "https://github.com/testuser/TestRepo",
  "owner": {
    "login": "testuser",
    "avatar_url": "https://example.com/avatar.jpg"
  },
  "license": {
    "key": "apache-2.0",
    "name": "Apache License 2.0",
    "url": "https://api.github.com/licenses/apache-2.0"
  }
}''';
        fakeHttpClient.responses.add(http.Response(responseJson, 200));

        // When
        await container.read(
          _testFetchRepoDetailProvider(('testuser', 'TestRepo')).future,
        );

        // Then
        final repoDetails = container.read(repoDetailStoreProvider);
        final repoDetail = repoDetails.values.first;
        expect(repoDetail.id.value, '456');
        expect(repoDetail.fullName, 'testuser/TestRepo');
        expect(repoDetail.description, 'Test Description');
        expect(repoDetail.ownerName, 'testuser');
        expect(repoDetail.ownerAvatarUrl, 'https://example.com/avatar.jpg');
        expect(repoDetail.starsCount, 100);
        expect(repoDetail.forksCount, 25);
        expect(repoDetail.subscribersCount, 15);
        expect(repoDetail.language, 'Rust');
        expect(repoDetail.licenseName, 'Apache License 2.0');
      },
    );

    test(
      'Given API response with null optional fields, '
      'when fetchRepoDetail is called, '
      'then handles null fields gracefully',
      () async {
        // Given
        const responseJson = '''
{
  "id": 789,
  "name": "SimpleRepo",
  "full_name": "user/SimpleRepo",
  "description": null,
  "stargazers_count": 0,
  "forks_count": 0,
  "subscribers_count": 0,
  "language": null,
  "html_url": "https://github.com/user/SimpleRepo",
  "owner": {
    "login": "user",
    "avatar_url": null
  },
  "license": null
}''';
        fakeHttpClient.responses.add(http.Response(responseJson, 200));

        // When
        await container.read(
          _testFetchRepoDetailProvider(('user', 'SimpleRepo')).future,
        );

        // Then
        final repoDetails = container.read(repoDetailStoreProvider);
        final repoDetail = repoDetails.values.first;
        expect(repoDetail.fullName, 'user/SimpleRepo');
        expect(repoDetail.description, null);
        expect(repoDetail.ownerAvatarUrl, null);
        expect(repoDetail.language, null);
        expect(repoDetail.licenseName, null);
      },
    );

    test(
      'Given previous repo details, '
      'when fetchRepoDetail is called with different repo, '
      'then adds the new repo detail to store',
      () async {
        // Given - Add initial repo detail
        container.read(repoDetailStoreProvider.notifier).set(
              RepoDetail(
                id: RepoDetailId('999'),
                fullName: 'olduser/OldRepo',
              ),
            );
        var repoDetails = container.read(repoDetailStoreProvider);
        expect(repoDetails.length, 1);

        // When - Fetch new repo detail
        const responseJson = '''
{
  "id": 100,
  "name": "NewRepo",
  "full_name": "newuser/NewRepo",
  "description": "New Description",
  "stargazers_count": 50,
  "forks_count": 10,
  "subscribers_count": 5,
  "language": "Go",
  "html_url": "https://github.com/newuser/NewRepo",
  "owner": {
    "login": "newuser",
    "avatar_url": "https://example.com/new.jpg"
  },
  "license": null
}''';
        fakeHttpClient.responses.add(http.Response(responseJson, 200));
        await container.read(
          _testFetchRepoDetailProvider(('newuser', 'NewRepo')).future,
        );

        // Then
        repoDetails = container.read(repoDetailStoreProvider);
        expect(repoDetails.length, 2);
        final newRepoDetail = repoDetails[RepoDetailId('100')];
        expect(newRepoDetail?.fullName, 'newuser/NewRepo');
        expect(newRepoDetail?.ownerName, 'newuser');
      },
    );

    test(
      'Given successful API response, when fetchRepoDetail is called, '
      'then API client is invoked once',
      () async {
        // Given
        const responseJson = '''
{
  "id": 555,
  "name": "Repo",
  "full_name": "user/Repo",
  "stargazers_count": 0,
  "forks_count": 0,
  "subscribers_count": 0,
  "html_url": "https://github.com/user/Repo",
  "owner": {
    "login": "user",
    "avatar_url": null
  }
}''';
        fakeHttpClient.responses.add(http.Response(responseJson, 200));

        // When
        await container.read(
          _testFetchRepoDetailProvider(('user', 'Repo')).future,
        );

        // Then
        expect(fakeHttpClient.callCount, 1);
      },
    );

    test(
      'Given multiple fetchRepoDetail calls, '
      'then stores all fetched repositories in store',
      () async {
        // Given
        const response1Json = '''
{
  "id": 1,
  "name": "Repo1",
  "full_name": "user1/Repo1",
  "stargazers_count": 10,
  "forks_count": 2,
  "subscribers_count": 1,
  "html_url": "https://github.com/user1/Repo1",
  "owner": {
    "login": "user1",
    "avatar_url": null
  }
}''';
        const response2Json = '''
{
  "id": 2,
  "name": "Repo2",
  "full_name": "user2/Repo2",
  "stargazers_count": 20,
  "forks_count": 4,
  "subscribers_count": 2,
  "html_url": "https://github.com/user2/Repo2",
  "owner": {
    "login": "user2",
    "avatar_url": null
  }
}''';
        fakeHttpClient.responses.add(http.Response(response1Json, 200));
        fakeHttpClient.responses.add(http.Response(response2Json, 200));

        // When
        await container.read(
          _testFetchRepoDetailProvider(('user1', 'Repo1')).future,
        );
        await container.read(
          _testFetchRepoDetailProvider(('user2', 'Repo2')).future,
        );

        // Then
        final repoDetails = container.read(repoDetailStoreProvider);
        expect(repoDetails.length, 2);
        expect(
          repoDetails.values.map((r) => r.fullName).toList(),
          ['user1/Repo1', 'user2/Repo2'],
        );
      },
    );
  });
}
