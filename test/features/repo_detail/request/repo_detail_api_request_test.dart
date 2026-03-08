import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;

import 'package:reeepo/features/repo_detail/model/repo_detail.dart';
import 'package:reeepo/features/repo_detail/request/repo_detail_api_request.dart';

void main() {
  group('RepoDetailAPIRequest', () {
    test(
      'Given owner and repo name, '
      'then constructs correct API path',
      () {
        // Given
        final request = RepoDetailAPIRequest(
          owner: 'octocat',
          repo: 'Hello-World',
        );

        // Then
        expect(request.path, '/repos/octocat/Hello-World');
      },
    );

    test(
      'Given a successful API response, '
      'then parses GitHub API response into RepoDetail model',
      () {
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
        final response = http.Response(responseJson, 200);
        final request = RepoDetailAPIRequest(
          owner: 'octocat',
          repo: 'Hello-World',
        );

        // When
        final repoDetail = request.parse(response);

        // Then
        expect(repoDetail.id.value, '1296269');
        expect(repoDetail.fullName, 'octocat/Hello-World');
        expect(repoDetail.description, 'This your first repo!');
        expect(repoDetail.starsCount, 80);
        expect(repoDetail.forksCount, 9);
        expect(repoDetail.subscribersCount, 42);
        expect(repoDetail.language, 'Dart');
        expect(repoDetail.repositoryUrl, 'https://github.com/octocat/Hello-World');
        expect(repoDetail.ownerName, 'octocat');
        expect(repoDetail.ownerAvatarUrl,
            'https://github.com/images/error/octocat_happy.gif');
        expect(repoDetail.licenseName, 'MIT License');
        expect(repoDetail.licenseUrl, 'https://api.github.com/licenses/mit');
      },
    );

    test(
      'Given an API response with null optional fields, '
      'then handles null fields gracefully',
      () {
        // Given
        const responseJson = '''
{
  "id": 123,
  "name": "TestRepo",
  "full_name": "testuser/TestRepo",
  "description": null,
  "stargazers_count": 5,
  "forks_count": 1,
  "subscribers_count": 0,
  "language": null,
  "html_url": "https://github.com/testuser/TestRepo",
  "owner": {
    "login": "testuser",
    "avatar_url": null
  },
  "license": null
}''';
        final response = http.Response(responseJson, 200);
        final request = RepoDetailAPIRequest(
          owner: 'testuser',
          repo: 'TestRepo',
        );

        // When
        final repoDetail = request.parse(response);

        // Then
        expect(repoDetail.id.value, '123');
        expect(repoDetail.fullName, 'testuser/TestRepo');
        expect(repoDetail.description, null);
        expect(repoDetail.language, null);
        expect(repoDetail.ownerAvatarUrl, null);
        expect(repoDetail.licenseName, null);
        expect(repoDetail.licenseUrl, null);
      },
    );

    test(
      'Given API request, '
      'then HTTP method is GET',
      () {
        // Given
        final request = RepoDetailAPIRequest(
          owner: 'octocat',
          repo: 'Hello-World',
        );

        // Then
        expect(request.method.toString(), 'HttpMethod.get');
      },
    );

    test(
      'Given API request, '
      'then parameters are empty',
      () {
        // Given
        final request = RepoDetailAPIRequest(
          owner: 'octocat',
          repo: 'Hello-World',
        );

        // Then
        expect(request.parameters, {});
      },
    );

    test(
      'Given API request, '
      'then data is empty',
      () {
        // Given
        final request = RepoDetailAPIRequest(
          owner: 'octocat',
          repo: 'Hello-World',
        );

        // Then
        expect(request.data, {});
      },
    );

    test(
      'Given different owner and repo names, '
      'then path updates accordingly',
      () {
        // Given
        final request1 = RepoDetailAPIRequest(
          owner: 'google',
          repo: 'flutter',
        );
        final request2 = RepoDetailAPIRequest(
          owner: 'facebook',
          repo: 'react',
        );

        // Then
        expect(request1.path, '/repos/google/flutter');
        expect(request2.path, '/repos/facebook/react');
      },
    );
  });
}
