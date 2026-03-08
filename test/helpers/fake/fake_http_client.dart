import 'package:http/http.dart' as http;

class FakeHttpClient extends http.BaseClient {
  FakeHttpClient({required this.responses});

  final List<http.Response> responses;
  int _callCount = 0;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    if (_callCount >= responses.length) {
      throw Exception('No more responses configured');
    }
    final response = responses[_callCount];
    _callCount++;
    return http.StreamedResponse(
      Stream.value(response.bodyBytes),
      response.statusCode,
      headers: response.headers,
    );
  }

  int get callCount => _callCount;
  void reset() => _callCount = 0;
}
