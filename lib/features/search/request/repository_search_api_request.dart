import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:reeepo/core/http/model/api_request.dart';
import 'package:reeepo/core/http/model/http_method.dart';
import 'package:reeepo/core/model/repository.dart';

class RepositorySearchAPIRequest extends ApiRequest<List<Repository>> {
  RepositorySearchAPIRequest({
    required this.query,
    this.sort,
    this.order,
    this.perPage = 20,
    this.page = 1,
  });

  final String query;
  final String? sort;
  final String? order;
  final int perPage;
  final int page;

  @override
  String get path => '/search/repositories';

  @override
  HttpMethod get method => HttpMethod.get;

  @override
  Map<String, dynamic> get parameters {
    return {
      'q': query,
      if (sort != null) 'sort': sort,
      if (order != null) 'order': order,
      'per_page': perPage.toString(),
      'page': page.toString(),
    };
  }

  @override
  Map<String, dynamic> get data => {};

  @override
  List<Repository> parse(http.Response response) {
    final json = jsonDecode(response.body) as Map<String, dynamic>;
    final items = json['items'] as List<dynamic>?;

    if (items == null) {
      return [];
    }

    return items
        .cast<Map<String, dynamic>>()
        .map((item) => Repository.fromJson(_mapGitHubToRepository(item)))
        .toList();
  }

  /// Maps GitHub API response fields to Repository model fields
  Map<String, dynamic> _mapGitHubToRepository(Map<String, dynamic> item) {
    final owner = item['owner'] as Map<String, dynamic>?;

    return {
      'id': item['id'],
      'name': item['name'],
      'description': item['description'],
      'thumbnailUrl': owner?['avatar_url'],
      'owner': owner?['login'],
    };
  }
}
