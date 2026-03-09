# Reeepo - GitHub Repository Explorer

A modern Flutter application for searching and exploring GitHub repositories with advanced features like pagination, favorites management, and detailed repository information.

![Reeepo Character](doc/media/character.png)

## Table of Contents

- [Features](#features)
- [Architecture](#architecture)
- [Prerequisites](#prerequisites)
- [Installation & Setup](#installation--setup)
- [Development Commands](#development-commands)
- [Testing](#testing)
- [Project Structure](#project-structure)
- [API Client](#api-client)
- [Future Enhancements](#future-enhancements)

---

## Features

✨ **Search Repositories** - Real-time GitHub repository search with debounced input
📊 **Pagination** - Infinite scroll pagination to load more results
⭐ **Favorites** - Persist your favorite repositories locally
🔍 **Repository Details** - View comprehensive repository information including:

- Stars, forks, and watchers
- Primary programming language
- License information
- Creation and update dates
- Repository topics/tags

🌙 **Dark Mode** - Full dark theme support
🌐 **Internationalization** - English and Japanese language support
🏗️ **Clean Architecture** - Feature-based modular architecture
🧪 **Comprehensive Testing** - Unit tests, widget tests, and E2E tests

---

## Architecture

The app follows **Clean Architecture** principles with a feature-based modular structure:

```
Presentation (Views)
    ↓
State Management (ViewModels + Riverpod)
    ↓
Business Logic (Facades)
    ↓
Data Caching (Stores)
    ↓
Data Layer (API Requests)
    ↓
Network (HTTP Client)
```

### Key Technologies

- **State Management:** Riverpod + Flutter Hooks
- **HTTP Client:** Custom implementation with `http` package
- **Local Storage:** SharedPreferences
- **Testing:** Patrol (E2E), Flutter Test (Unit/Widget)
- **Code Generation:** Intl for localization

### Three Main Features

1. **Search** - Find GitHub repositories by query
2. **Repository Detail** - View comprehensive repo information
3. **Favorites** - Manage your favorite repositories

For detailed architecture documentation, see [doc/ARCHITECTURE.md](doc/ARCHITECTURE.md) and [doc/FEATURES_DETAILED.md](doc/FEATURES_DETAILED.md).

---

## Prerequisites

### System Requirements

- **Flutter:** 3.10.0 or higher
- **Dart:** 3.10.0 or higher
- **Android:** API level 21 or higher
- **iOS:** 12.0 or higher

### Tools to Install

**Flutter SDK**

```bash
https://flutter.dev/docs/get-started/install

# Verify installation
flutter doctor
```

**Patrol CLI (for E2E testing)**

```bash
# Install Patrol CLI
dart pub global activate patrol

# Verify installation
patrol --version
```

See [Patrol Documentation](https://patrol.leancode.co/documentation#setup) for detailed setup instructions.

**Very Good CLI (for testing & linting)**

```bash
# Install Very Good CLI
dart pub global activate very_good_cli

# Verify installation
very_good --version
```

See [Very Good CLI Package](https://pub.dev/packages/very_good_cli) for more information.

---

## Installation & Setup

### 1. Clone the Repository

```bash
git clone <repository-url>
cd reeepo
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Generate Code (if needed)

```bash
flutter pub run build_runner build
```

### 4. Select Build Flavor

The app supports two build flavors:

- **dev** - Development environment (with debug banner)
- **prod** - Production environment (optimized)

---

## Development Commands

### Running the App

```bash
# Run in development flavor (default)
flutter run --flavor dev

# Run in production flavor
flutter run --flavor prod

# Run on specific device
flutter run --flavor dev -d <device_id>

# Run with verbose output
flutter run --flavor dev -v

# List available devices
flutter devices
```

### Code Quality

```bash
# Analyze code for issues
flutter analyze

# Format code
dart format lib test

# Check formatting
dart format --set-exit-if-changed lib test

# Get code coverage
very_good test --coverage
```

### Package Management

```bash
# Get dependencies
flutter pub get

# Upgrade dependencies
flutter pub upgrade

# Check for outdated packages
flutter pub outdated
```

---

## Testing

### Unit & Widget Tests

```bash
# Run all tests
flutter test

# Run tests in a specific directory
flutter test test/features/search/

# Run a single test file
flutter test test/features/search/viewmodel/search_view_model_test.dart

# Run with coverage
very_good test --coverage

# Run tests in watch mode
flutter test --watch

# Run tests with verbose output
flutter test -v
```

### E2E Tests (Patrol)

**Prerequisites:**

- Patrol CLI installed: `dart pub global activate patrol`
- Physical device or emulator running
- See [Patrol Setup Documentation](https://patrol.leancode.co/documentation#setup) for detailed configuration

```bash
# Run all E2E tests
patrol test -t patrol_test/ --flavor dev

# Run specific test
patrol test -t patrol_test/features/search/ --flavor dev

# Run with verbose output
patrol test -t patrol_test/ --flavor dev -v

# Run on specific emulator/device
patrol test -t patrol_test/ --flavor dev -d <device_id>

# List available devices
flutter devices
```

**Visual Walkthrough:** See [doc/media/e2e_test_walkthrough.mov](doc/media/e2e_test_walkthrough.mov) for a video demonstration of E2E tests running with Patrol.

### Test Coverage

```bash
# Generate coverage report
very_good test --coverage

# View coverage (on macOS)
open coverage/index.html
```

---

## Project Structure

```
reeepo/
├── lib/
│   ├── main.dart                      # App entry point
│   ├── core/                          # Shared utilities & services
│   │   ├── http/                      # HTTP client abstraction
│   │   ├── model/                     # Core domain models
│   │   ├── store/                     # In-memory state caches
│   │   ├── application/               # Dependency injection
│   │   ├── theme/                     # UI themes
│   │   ├── widgets/                   # Reusable UI components
│   │   ├── constants.dart
│   │   └── flavors.dart
│   ├── features/
│   │   ├── search/                    # Search repositories feature
│   │   ├── repo_detail/               # Repository detail feature
│   │   └── favorites/                 # Favorites management feature
│   └── l10n/                          # Localization files
├── test/                              # Unit & widget tests
├── patrol_test/                       # E2E tests
├── doc/
│   ├── ARCHITECTURE.md                # Architecture guide
│   ├── FEATURES_DETAILED.md           # Feature implementation details
│   └── ...
├── android/                           # Android native code
├── ios/                               # iOS native code
├── pubspec.yaml                       # Dependencies
├── analysis_options.yaml              # Linting rules
├── CLAUDE.md                          # Claude Code guidance
└── README.md                          # This file
```

For detailed file structure breakdown, see the [Architecture Documentation](doc/ARCHITECTURE.md#project-structure).

---

## API Client

### Overview

The app uses a custom HTTP client implementation (`ApiClient`) that provides type-safe, request-based API communication.

### How It Works

All API requests extend `ApiRequest<T>`:

```dart
class RepositorySearchAPIRequest extends ApiRequest<List<Repository>> {
  const RepositorySearchAPIRequest({
    required this.query,
    required this.page,
  });

  final String query;
  final int page;

  @override
  String get path => '/search/repositories';

  @override
  HttpMethod get method => HttpMethod.get;

  @override
  Map<String, String> get headers => {
    'Accept': 'application/vnd.github.v3+json',
  };

  @override
  Map<String, dynamic> get data => {}; // For POST/PATCH/PUT

  @override
  Map<String, String> get parameters => {
    'q': query,
    'page': '$page',
    'per_page': '30',
    'sort': 'stars',
  };

  @override
  List<Repository> parse(http.Response response) {
    // Parse response and return typed result
    final json = jsonDecode(response.body);
    return (json['items'] as List)
        .map((item) => Repository.fromJson(item))
        .toList();
  }
}
```

### Using the Client

```dart
final apiClient = ref.watch(apiClientProvider);
final repositories = await apiClient.sendRequest(
  RepositorySearchAPIRequest(query: 'flutter', page: 1),
);
```

### Components

- **ApiClient** - Interface for HTTP operations
- **ApiClientImpl** - Concrete implementation using `http` package
- **ApiRequest<T>** - Abstract base for typed API requests
- **HttpMethod** - Enum: get, post, patch, put, delete
- **NoResponseApiRequest** - For 204 No Content responses

### Supported Methods

- GET - Fetch data
- POST - Create resources
- PATCH - Partial updates
- PUT - Full resource replacement
- DELETE - Remove resources

---

## Build Flavors

### Development (dev)

```bash
flutter run --flavor dev
```

- Debug banner visible
- Verbose logging
- Hot reload enabled
- Connected to dev API

### Production (prod)

```bash
flutter run --flavor prod
```

- No debug banner
- Optimized performance
- Connected to prod API
- Release builds only

Configure flavors in `pubspec.yaml`:

```yaml
flutter:
  generate: true

patrol:
  app_name: reeepo
  android:
    package_name: com.example.reeepo
    flavor: dev
```

---

## Development Workflow

### 1. Start Development

```bash
flutter pub get
flutter run --flavor dev
```

### 2. Make Changes

- Edit files in `lib/` directory
- Hot reload will update the app (press `r` in terminal)
- For major changes, hot restart (press `R`)

### 3. Run Tests

```bash
flutter test
```

### 4. Check Code Quality

```bash
flutter analyze
dart format lib test
```

### 5. Commit Changes

```bash
git add .
git commit -m "feat: Add new feature"
```

---

## Localization

The app supports multiple languages via ARB files.

### Supported Languages

- English (en)
- Japanese (ja)

### Adding a New Translation

1. Edit `lib/l10n/app_en.arb` for English strings
2. Edit `lib/l10n/app_ja.arb` for Japanese strings
3. Run `flutter pub get` to regenerate localizations
4. Use in code: `AppLocalizations.of(context).yourKey`

### Using Translations

```dart
// In widgets
Text(AppLocalizations.of(context).searchLabel)

// Get localization
final l10n = AppLocalizations.of(context);
print(l10n.appTitle);
```

---

## CI/CD Pipeline

The project includes automated testing via GitHub Actions. Tests run on:

- Every pull request to `main`
- Code analysis with `flutter analyze`
- Unit/widget tests with `very_good test`

See [.github/workflows/ci.yaml](.github/workflows/ci.yaml) for configuration.

---

## Debugging

### Flutter DevTools

```bash
# Start DevTools
flutter pub global activate devtools
flutter pub global run devtools

# Or use integrated DevTools
flutter run --flavor dev

# Then press 'd' in the terminal
```

### Logging

```dart
import 'package:flutter/foundation.dart';

if (kDebugMode) {
  debugPrint('Debug message');
}
```

### Hot Reload & Hot Restart

```bash
# In running app terminal:
r    # Hot reload (preserves state)
R    # Hot restart (full app restart)
h    # Show help
q    # Quit
```

---

## Troubleshooting

### "Command not found: flutter"

```bash
export PATH="$PATH:`flutter/bin`"
```

### "Pub cache is not up to date"

```bash
flutter pub get
flutter pub upgrade
```

### "Device not found"

```bash
flutter devices
# Ensure device is connected or emulator is running
```

### "Build failed"

```bash
flutter clean
flutter pub get
flutter run --flavor dev
```

### "Tests failing after pulling changes"

```bash
flutter pub get
flutter test
```

---

## Future Enhancements

### Planned Features

1. **Form Data Request Support**
   - Implement `FormRequest` for multipart uploads
   - Support file uploads to GitHub API

2. **API Authorization**
   - Handle token refresh on 401 errors
   - Support GitHub OAuth authentication
   - Implement custom `Authorizer` interface

3. **Android Icons**
   - Add monochrome icon support for Material You
   - Support themed app icons

4. **Additional Search Filters**
   - Filter by language, stars, forks
   - Filter by creation/update date range

5. **Repository Statistics**
   - Display contributor graphs
   - Show commit history timeline

6. **Advanced Caching**
   - Implement offline mode
   - Add cache expiration policies

7. **Comprehensive Error Handling**
   - Structured error propagation to ViewModels
   - Localized error messages in UI
   - Implement error reason tracking in ViewPhase

For detailed enhancement proposals, see below.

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

### Comprehensive Error Handling with Localization

Implement a structured error handling system where errors propagate to ViewModels, emit localized error messages, and display them in the UI:

#### 1. Define Error Reason Type

```dart
// lib/core/model/error_reason.dart
enum ErrorReason {
  networkError,
  notFound,
  unauthorized,
  serverError,
  unknownError,
}

extension ErrorReasonLocalization on ErrorReason {
  String localize(AppLocalizations l10n) {
    switch (this) {
      case ErrorReason.networkError:
        return l10n.errorNetworkMessage;
      case ErrorReason.notFound:
        return l10n.errorNotFoundMessage;
      case ErrorReason.unauthorized:
        return l10n.errorUnauthorizedMessage;
      case ErrorReason.serverError:
        return l10n.errorServerMessage;
      case ErrorReason.unknownError:
        return l10n.errorUnknownMessage;
    }
  }
}
```

#### 2. Extend ViewPhase with Error Reason

```dart
// lib/features/search/model/search_view_phase.dart
@immutable
final class SearchPhase extends ViewPhaseAdapter<SearchPhase>
    with
        ViewPhaseAdapterInitializing<SearchPhase>,
        ViewPhaseAdapterFetching<SearchPhase>,
        ViewPhaseAdapterPaging<SearchPhase> {
  SearchPhase({
    Set<ViewStage> stages = const {ViewStage.initializing},
    this.currentPage = 1,
    this.currentQuery = '',
    this.errorReason,  // NEW: Track error reason
  }) : super.from(stages);

  final int currentPage;
  final String currentQuery;
  final ErrorReason? errorReason;  // NEW: Store why error occurred

  SearchPhase copyWith({
    Set<ViewStage>? stages,
    int? currentPage,
    String? currentQuery,
    ErrorReason? errorReason,
  }) {
    return SearchPhase(
      stages: stages ?? this.stages,
      currentPage: currentPage ?? this.currentPage,
      currentQuery: currentQuery ?? this.currentQuery,
      errorReason: errorReason ?? this.errorReason,
    );
  }
}
```

#### 3. Update Facade to Catch and Propagate Errors

```dart
// lib/features/search/facade/search_facade.dart
abstract final class SearchFacade {
  static Future<void> searchRepositories({
    required WidgetRef ref,
    required String query,
    required int page,
  }) async {
    final apiClient = ref.read(apiClientProvider);
    final store = ref.read(repositoriesStoreProvider.notifier);
    final viewModel = ref.read(searchViewModelProvider.notifier);

    try {
      final request = RepositorySearchAPIRequest(query: query, page: page);
      final repositories = await apiClient.sendRequest(request);
      store.add(repositories);
    } on SocketException catch (_) {
      // Network error
      viewModel._emitError(ErrorReason.networkError);
    } on HttpException catch (e) {
      // HTTP error
      if (e.statusCode == 404) {
        viewModel._emitError(ErrorReason.notFound);
      } else if (e.statusCode == 401) {
        viewModel._emitError(ErrorReason.unauthorized);
      } else {
        viewModel._emitError(ErrorReason.serverError);
      }
    } catch (e) {
      // Unknown error
      viewModel._emitError(ErrorReason.unknownError);
    }
  }
}
```

#### 4. Update ViewModel to Handle Errors

```dart
// lib/features/search/viewmodel/search_view_model.dart
class SearchViewModel extends Notifier<SearchPhase>
    with ViewModelMixin<SearchPhase> {
  @override
  SearchPhase build() => SearchPhase();

  Future<void> search({required String query}) async {
    state = state.withQuery(query).withPage(1);
    await runWithTransitions(_transitions.fetch(), () async {
      await SearchFacade.searchRepositories(
        ref: ref,
        query: query,
        page: 1,
      );
    });
  }

  // NEW: Helper to emit error with reason
  void _emitError(ErrorReason reason) {
    state = state.copyWith(
      stages: {ViewStage.error},
      errorReason: reason,
    );
  }

  // NEW: Helper to clear error
  void clearError() {
    state = state.copyWith(
      stages: {ViewStage.initializing},
      errorReason: null,
    );
  }
}
```

#### 5. Display Localized Errors in UI

```dart
// lib/features/search/view/search_screen.dart
class SearchScreen extends HookConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final phase = ref.watch(searchViewModelProvider);
    final viewModel = ref.read(searchViewModelProvider.notifier);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: phase.hasError
          ? ErrorWidget(
              message: phase.errorReason!.localize(l10n),
              onRetry: () {
                viewModel.clearError();
                viewModel.search(query: phase.currentQuery);
              },
            )
          : // ... rest of UI
    );
  }
}
```

#### 6. Add Localization Strings

```json
// lib/l10n/app_en.arb
{
  "errorNetworkMessage": "Network connection failed. Please check your internet connection.",
  "errorNotFoundMessage": "Repository not found. Please verify the search query.",
  "errorUnauthorizedMessage": "Authentication required. Please log in again.",
  "errorServerMessage": "Server error. Please try again later.",
  "errorUnknownMessage": "An unexpected error occurred. Please try again."
}
```

```json
// lib/l10n/app_ja.arb
{
  "errorNetworkMessage": "ネットワーク接続に失敗しました。インターネット接続を確認してください。",
  "errorNotFoundMessage": "リポジトリが見つかりません。検索クエリを確認してください。",
  "errorUnauthorizedMessage": "認証が必要です。もう一度ログインしてください。",
  "errorServerMessage": "サーバーエラーが発生しました。後でもう一度お試しください。",
  "errorUnknownMessage": "予期しないエラーが発生しました。もう一度お試しください。"
}
```

#### Benefits

- **Type-Safe Errors** - Enum prevents invalid error types
- **Structured Error Flow** - Errors always reach ViewModels where state is managed
- **Localized Messages** - Errors automatically display in user's language
- **Retry Capability** - UI can clear error and retry operation
- **Consistent Pattern** - All features use the same error handling approach

---

## Additional Resources

- [Architecture Guide](doc/ARCHITECTURE.md) - Deep dive into app architecture
- [Features Implementation](doc/FEATURES_DETAILED.md) - Detailed feature implementations
- [CLAUDE.md](CLAUDE.md) - Claude Code guidance for this project
- [Flutter Documentation](https://flutter.dev/docs)
- [Riverpod Documentation](https://riverpod.dev)
- [GitHub API Documentation](https://docs.github.com/en/rest)

---

## Contributing

When adding new features, follow the architecture patterns:

1. **Create Feature Directory** - Follow the structure: `view/`, `viewmodel/`, `facade/`, `model/`, etc.
2. **Use Riverpod Providers** - Create `NotifierProvider` for mutable state
3. **Implement Facades** - Keep business logic in facade classes
4. **Write Tests** - Add unit, widget, and E2E tests
5. **Document Code** - Add comments for complex logic
6. **Run Quality Checks** - Execute `flutter analyze` before committing

---

## License

This project is provided as-is for educational and development purposes.

---

## Support

For issues, questions, or suggestions:

1. Check existing documentation in `doc/` folder
2. Review code comments and examples in `lib/`
3. Consult Flutter and Riverpod official documentation
4. Create detailed issue reports with reproduction steps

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
