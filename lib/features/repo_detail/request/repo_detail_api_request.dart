import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:reeepo/core/http/model/api_request.dart';
import 'package:reeepo/core/http/model/http_method.dart';
import 'package:reeepo/features/repo_detail/model/repo_detail.dart';

class RepoDetailAPIRequest extends ApiRequest<RepoDetail> {
  RepoDetailAPIRequest({
    required this.owner,
    required this.repo,
  });

  final String owner;
  final String repo;

  @override
  String get path => '/repos/$owner/$repo';

  @override
  HttpMethod get method => HttpMethod.get;

  @override
  Map<String, dynamic> get parameters => {};

  @override
  Map<String, dynamic> get data => {};

  @override
  RepoDetail parse(http.Response response) {
    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return RepoDetail.fromJson(_mapGitHubToRepoDetail(json));
  }

  /// Maps GitHub API response fields to RepoDetail model fields
  Map<String, dynamic> _mapGitHubToRepoDetail(Map<String, dynamic> json) {
    final owner = json['owner'] as Map<String, dynamic>?;
    final license = json['license'] as Map<String, dynamic>?;

    return {
      'id': json['id'],
      'fullName': json['full_name'],
      'ownerAvatarUrl': owner?['avatar_url'],
      'subscribersCount': json['subscribers_count'],
      'repositoryUrl': json['html_url'],
      'ownerName': owner?['login'],
      'licenseName': license?['name'],
      'licenseUrl': license?['url'],
      'description': json['description'],
      'starsCount': json['stargazers_count'],
      'forksCount': json['forks_count'],
      'language': json['language'],
    };
  }
}
