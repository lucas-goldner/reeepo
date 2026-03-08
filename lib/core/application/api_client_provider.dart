import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:http/http.dart' as http;

import 'package:reeepo/core/constants.dart';
import 'package:reeepo/core/http/client/api_client.dart';
import 'package:reeepo/core/http/client/api_client_impl.dart';

final httpClientProvider = Provider<http.Client>((ref) {
  return http.Client();
});

final apiClientProvider = Provider<ApiClient>((ref) {
  final httpClient = ref.watch(httpClientProvider);

  return ApiClientImpl(httpClient: httpClient, baseUrl: ApiConstants.baseUrl);
});
