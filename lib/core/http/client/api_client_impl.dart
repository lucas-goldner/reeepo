import 'dart:convert';

import 'package:http/http.dart' as http;

import 'package:reeepo/core/http/client/api_client.dart';
import 'package:reeepo/core/http/model/api_request.dart';
import 'package:reeepo/core/http/model/http_method.dart';

class ApiClientImpl implements ApiClient {
  ApiClientImpl({required http.Client httpClient, required String baseUrl})
    : _httpClient = httpClient,
      _baseUrl = baseUrl;

  final http.Client _httpClient;
  final String _baseUrl;

  @override
  Future<T> sendRequest<T>(ApiRequest<T> request) async {
    final url = Uri.parse('$_baseUrl${request.path}');
    final uri = request.parameters.isNotEmpty
        ? url.replace(queryParameters: request.parameters)
        : url;

    late final http.Response response;

    switch (request.method) {
      case HttpMethod.get:
        response = await _httpClient.get(uri, headers: request.headers);

      case HttpMethod.post:
        response = await _httpClient.post(
          uri,
          headers: request.headers,
          body: _getBody(request),
        );

      case HttpMethod.patch:
        response = await _httpClient.patch(
          uri,
          headers: request.headers,
          body: _getBody(request),
        );

      case HttpMethod.put:
        response = await _httpClient.put(
          uri,
          headers: request.headers,
          body: _getBody(request),
        );

      case HttpMethod.delete:
        response = await _httpClient.delete(
          uri,
          headers: request.headers,
          body: _getBody(request),
        );
    }

    return request.parse(response);
  }

  String _getBody(ApiRequest<dynamic> request) {
    if (request.data.isEmpty) {
      return '';
    }
    return jsonEncode(request.data);
  }
}
