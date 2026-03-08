import 'package:http/http.dart' as http;

import 'package:reeepo/system/http/model/http_method.dart';

abstract class ApiRequest<T> {
  const ApiRequest();

  String get path;
  HttpMethod get method;
  Map<String, dynamic> get parameters;
  Map<String, dynamic> get data;
  T parse(http.Response response);
  bool get shouldReauthorize => true;
  Map<String, String>? get headers => null;

  @override
  String toString() {
    return '''
    {
      path: $path,
      method: $method
      parameters: $parameters,
      data: $data,
    }
      ''';
  }
}

abstract class NoResponseApiRequest extends ApiRequest<void> {
  const NoResponseApiRequest();

  @override
  void parse(http.Response response) {
    return;
  }
}
