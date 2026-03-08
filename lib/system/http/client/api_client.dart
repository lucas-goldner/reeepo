import 'package:reeepo/system/http/model/api_request.dart';

// ignore: one_member_abstracts
abstract interface class ApiClient {
  Future<T> sendRequest<T>(ApiRequest<T> request);
}
