import 'package:http/http.dart' as http;

import 'package:reeepo/core/http/model/api_request.dart';
import 'package:reeepo/core/http/model/http_method.dart';

class TestApiRequest<T> extends ApiRequest<T> {
  TestApiRequest({
    required this.path,
    required this.method,
    required this.parseFunction,
    this.parameters = const {},
    this.data = const {},
    this.headers,
    this.shouldReauthorize = true,
  });

  @override
  final String path;

  @override
  final HttpMethod method;

  @override
  final Map<String, dynamic> parameters;

  @override
  final Map<String, dynamic> data;

  @override
  final Map<String, String>? headers;

  @override
  final bool shouldReauthorize;

  final T Function(http.Response) parseFunction;

  @override
  T parse(http.Response response) => parseFunction(response);
}

class TestNoResponseApiRequest extends NoResponseApiRequest {
  const TestNoResponseApiRequest({
    required this.path,
    required this.method,
    this.parameters = const {},
    this.data = const {},
  });

  @override
  final String path;

  @override
  final HttpMethod method;

  @override
  final Map<String, dynamic> parameters;

  @override
  final Map<String, dynamic> data;
}
