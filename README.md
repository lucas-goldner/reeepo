# reeepo

Sample flutter app for fetching repository data from Github.

## Getting Started

For dev environment

```bash
$ flutter run --flavor dev
```

For prod environment

```bash
$ flutter run --flavor prod
```

For running E2E tests

```bash
$ patrol test -t patrol_test/ --flavor dev
```

## API Client

The app uses a custom HTTP client implementation (`ApiClient`) built with the `http` package. The implementation is located in `lib/core/http/` and includes:

- **ApiRequest**: Base class for defining API requests with support for request/response parsing
- **ApiClientImpl**: HTTP client implementation handling GET, POST, PATCH, PUT, and DELETE requests
- **HttpMethod**: Enum for HTTP methods (GET, POST, PATCH, PUT, DELETE)
- **NoResponseApiRequest**: For requests that return no response (204 No Content)

## Future Enhancements

### Form Data Request Support

For requests that need to send form data (multipart/form-data), implement a `FormRequest` interface:

```dart
// lib/core/http/model/form_request.dart
abstract class FormRequest implements ApiRequest<dynamic> {
  Map<String, String> get formData;
}

// Example usage
class UploadFileRequest extends FormRequest {
  @override
  String get path => '/upload';

  @override
  HttpMethod get method => HttpMethod.post;

  @override
  Map<String, String> get formData => {
    'username': 'john',
    'password': 'secret',
  };

  @override
  dynamic parse(http.Response response) => response.body;

  // ... other required properties
}
```

Then update `ApiClientImpl._getBody()` to handle form data:

```dart
String _getBody(ApiRequest<dynamic> request) {
  if (request is FormRequest) {
    return request.formData.toString();
  }
  if (request.data.isEmpty) {
    return '';
  }
  return jsonEncode(request.data);
}
```

### API Client Authorization Support

When authorization becomes important (e.g., handling token refresh on 401 errors), implement custom authorization logic:

```dart
// lib/core/http/delegate/authorizer.dart
abstract interface class Authorizer {
  bool shouldReauthorizeByRequest(ApiRequest<dynamic> request);
  bool shouldReauthorizeByException(dynamic error);
  Future<void> authorize(ApiClient client);
}

// Example implementation
class MyAuthorizer implements Authorizer {
  @override
  bool shouldReauthorizeByRequest(ApiRequest<dynamic> request) {
    return request.shouldReauthorize;
  }

  @override
  bool shouldReauthorizeByException(dynamic error) {
    return error.statusCode == 401;
  }

  @override
  Future<void> authorize(ApiClient client) async {
    // Implement token refresh logic here
  }
}
```

Then integrate it into `ApiClientImpl`:

```dart
// Restore ApiAssistant and ApiCommand classes for error recovery
// Update ApiClientImpl to use ApiAssistant for request execution with recovery
// Update api_client_provider.dart to provide the Authorizer implementation
```

### Android Monochrome Icon Support for Material UI

Currently, the app uses adaptive icons with background and foreground layers. In the future, we can support monochrome icons for Material UI on Android by:

1. Creating monochrome icon assets (PNG format) for each density bucket (mdpi, hdpi, xhdpi, xxhdpi, xxxhdpi)
2. Placing them in the flavor-specific `mipmap-*` directories
3. Enabling the `<monochrome>` element in `android/app/src/*/res/mipmap-anydpi-v26/ic_launcher.xml`

This will allow the system to use the monochrome icon in Material You-compatible applications and when the user enables grayscale display options.
