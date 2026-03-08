import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;

import 'package:reeepo/core/http/client/api_client_impl.dart';
import 'package:reeepo/core/http/model/http_method.dart';
import '../../../helpers/fake/fake_api_request.dart';
import '../../../helpers/fake/fake_http_client.dart';

void main() {
  group('ApiClientImpl', () {
    late FakeHttpClient fakeHttpClient;
    late ApiClientImpl apiClient;

    const baseUrl = 'https://api.example.com';

    setUp(() {
      fakeHttpClient = FakeHttpClient(responses: []);
      apiClient = ApiClientImpl(httpClient: fakeHttpClient, baseUrl: baseUrl);
    });

    group('GET requests', () {
      test('should send GET request and parse response', () async {
        const path = '/users';
        fakeHttpClient.responses.add(http.Response('{"id": 1}', 200));

        final request = TestApiRequest<String>(
          path: path,
          method: HttpMethod.get,
          parseFunction: (response) => response.body,
        );

        final result = await apiClient.sendRequest(request);

        expect(result, '{"id": 1}');
        expect(fakeHttpClient.callCount, 1);
      });

      test('should send GET request with query parameters', () async {
        const path = '/users';
        final parameters = {'page': '1', 'limit': '10'};
        fakeHttpClient.responses.add(http.Response('[]', 200));

        final request = TestApiRequest<String>(
          path: path,
          method: HttpMethod.get,
          parameters: parameters,
          parseFunction: (response) => response.body,
        );

        await apiClient.sendRequest(request);

        expect(fakeHttpClient.callCount, 1);
      });

      test('should send GET request with custom headers', () async {
        const path = '/users';
        const headers = {'Authorization': 'Bearer token123'};
        fakeHttpClient.responses.add(http.Response('{}', 200));

        final request = TestApiRequest<String>(
          path: path,
          method: HttpMethod.get,
          headers: headers,
          parseFunction: (response) => response.body,
        );

        await apiClient.sendRequest(request);

        expect(fakeHttpClient.callCount, 1);
      });
    });

    group('POST requests', () {
      test('should send POST request with JSON body', () async {
        const path = '/users';
        final data = {'name': 'John', 'email': 'john@example.com'};
        fakeHttpClient.responses.add(http.Response('{"id": 1}', 201));

        final request = TestApiRequest<String>(
          path: path,
          method: HttpMethod.post,
          data: data,
          parseFunction: (response) => response.body,
        );

        final result = await apiClient.sendRequest(request);

        expect(result, '{"id": 1}');
        expect(fakeHttpClient.callCount, 1);
      });

      test('should send POST request with no response', () async {
        fakeHttpClient.responses.add(http.Response('', 204));

        const request = TestNoResponseApiRequest(
          path: '/users/1/delete',
          method: HttpMethod.post,
        );

        await apiClient.sendRequest(request);

        expect(fakeHttpClient.callCount, 1);
      });
    });

    group('PATCH requests', () {
      test('should send PATCH request with JSON body', () async {
        const path = '/users/1';
        final data = {'name': 'Jane'};
        fakeHttpClient.responses.add(
          http.Response('{"id": 1, "name": "Jane"}', 200),
        );

        final request = TestApiRequest<String>(
          path: path,
          method: HttpMethod.patch,
          data: data,
          parseFunction: (response) => response.body,
        );

        await apiClient.sendRequest(request);

        expect(fakeHttpClient.callCount, 1);
      });
    });

    group('PUT requests', () {
      test('should send PUT request with JSON body', () async {
        const path = '/users/1';
        final data = {'name': 'Jane', 'email': 'jane@example.com'};
        fakeHttpClient.responses.add(http.Response('{"id": 1}', 200));

        final request = TestApiRequest<String>(
          path: path,
          method: HttpMethod.put,
          data: data,
          parseFunction: (response) => response.body,
        );

        await apiClient.sendRequest(request);

        expect(fakeHttpClient.callCount, 1);
      });
    });

    group('DELETE requests', () {
      test('should send DELETE request', () async {
        const path = '/users/1';
        fakeHttpClient.responses.add(http.Response('', 204));

        final request = TestApiRequest<String>(
          path: path,
          method: HttpMethod.delete,
          parseFunction: (response) => response.statusCode.toString(),
        );

        final result = await apiClient.sendRequest(request);

        expect(result, '204');
      });
    });
  });
}
