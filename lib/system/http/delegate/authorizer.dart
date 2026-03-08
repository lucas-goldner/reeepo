import 'package:reeepo/system/http/client/api_client.dart';
import 'package:reeepo/system/http/model/api_request.dart';

abstract interface class Authorizer {
  bool shouldReauthorizeByRequest(ApiRequest<dynamic> request);
  bool shouldReauthorizeByException(dynamic error);
  Future<void> authorize(ApiClient client);
}
