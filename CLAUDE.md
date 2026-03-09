# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Quick Commands

### Development
```bash
# Get dependencies
flutter pub get

# Run app in dev environment
flutter run --flavor dev

# Run app in prod environment
flutter run --flavor prod
```

### Testing
```bash
# Run all unit and widget tests
flutter test

# Run tests with coverage
very_good test --coverage

# Run single test file
flutter test test/path/to/test_file.dart

# Run e2e tests (requires physical device or emulator)
patrol test -t patrol_test/ --flavor dev
```

### Code Quality
```bash
# Run analyzer
flutter analyze

# View all linting issues
dart analyze

# Code generation (if needed for mocks/serialization)
dart run build_runner build
```

## Project Structure

### Core Architecture
The project follows a **feature-based architecture** with a shared core:

- **`lib/core/`** - Shared utilities and services
  - `http/` - Custom HTTP client implementation (`ApiClientImpl`) that handles GET, POST, PATCH, PUT, DELETE requests. Requests must extend `ApiRequest<T>` and implement parsing logic.
  - `application/` - Global Riverpod providers (`apiClientProvider`, `sharedPreferencesProvider`)
  - `store/` - Global state store (`RepositoriesStore`) - centralized repository data cache
  - `theme/` - Light and dark theme configuration
  - `viewmodel/` - Base ViewModel and ViewModelMixin for state management patterns
  - `model/` - Core models and `ViewPhase` system for managing UI states (initializing, fetching, paging, error)
  - `widgets/` - Shared UI components
  - `extensions/` - Dart extensions for common operations

- **`lib/features/`** - Feature modules, each with:
  - `view/` - Screen/page widgets (typically `ConsumerWidget` using Riverpod)
  - `viewmodel/` - Notifier providers managing state (extends `Notifier` with `ViewModelMixin`)
  - `facade/` - Business logic and API coordination
  - `widgets/` - Feature-specific UI components
  - `model/` - Feature-specific models and view phases
  - `request/` - API request classes extending `ApiRequest<T>`
  - `store/` - Feature-specific state stores (if needed)
  - `navigation/` - Navigation/routing for the feature

### State Management Pattern (Riverpod + ViewPhase)
The app uses a consistent pattern for managing UI state:

1. **ViewPhase** - Manages UI state stages (initializing, fetching, success, error, paging)
2. **NotifierProvider** - Holds the ViewPhase state
3. **Facade** - Contains business logic that updates the ViewModel
4. **ViewModelMixin** - Provides `runWithTransitions()` helper for handling async operations

Example:
```dart
// ViewModel
class MyViewModel extends Notifier<MyPhase> with ViewModelMixin<MyPhase> {
  Future<void> loadData() async {
    await runWithTransitions(_transitions.fetch(), () async {
      // Call facade
      await MyFacade.getData(ref: ref);
    });
  }
}

// In Widget
final viewPhase = ref.watch(myViewModelProvider);
if (viewPhase.isFetching) {
  return ShimmerLoader();
} else if (viewPhase.hasError) {
  return ErrorWidget();
} else {
  return SuccessWidget();
}
```

### HTTP Client
Custom API client implementation in `lib/core/http/`:
- **ApiRequest** - Abstract base class; each API call gets its own request class
- **ApiClientImpl** - Handles HTTP methods; `parse()` method converts response to model
- **HttpMethod** - Enum for request types

All requests must implement `ApiRequest<T>` with:
- `String get path` - API endpoint
- `HttpMethod get method` - HTTP method
- `Map<String, String> get headers` - Request headers
- `Map<String, dynamic> get data` - Request body (JSON)
- `Map<String, String> get parameters` - Query parameters
- `T parse(http.Response response)` - Parse response and return typed result

### Flavors
Two build flavors for different environments:
- `dev` - Development environment (debug banner visible)
- `prod` - Production environment

Flavor is set at app startup and accessible via `Flavor.getCurrentEnvironment`.

### Localization
Uses `intl` package with `l10n.yaml` configuration. Generated files are in `lib/l10n/`. Add translations to `lib/l10n/app_*.arb` files.

### Testing

**Unit & Widget Tests** (`test/`):
- Use `widget_test_helper.dart` for widget testing utilities
- Tests organized to mirror feature structure
- Run with `flutter test`

**E2E Tests** (`patrol_test/`):
- Uses Patrol framework for integration testing
- Test helpers in `patrol_test/robots/`
- Run with `patrol test`
- Configure app in `pubspec.yaml` patrol section

## Key Files & Patterns

- [lib/main.dart](lib/main.dart) - App initialization; loads SharedPreferences, sets up Riverpod
- [lib/core/store/repositories_store.dart](lib/core/store/repositories_store.dart) - Global repository cache
- [lib/core/http/client/api_client_impl.dart](lib/core/http/client/api_client_impl.dart) - HTTP implementation
- [lib/features/search/viewmodel/search_view_model.dart](lib/features/search/viewmodel/search_view_model.dart) - Example ViewModel pattern

## Common Development Tasks

### Adding a New API Endpoint
1. Create request class in `feature/request/` extending `ApiRequest<YourResponseType>`
2. Implement `parse()` to convert response to model
3. Call via `apiClientProvider` in facade

### Adding Feature State
1. Create `ViewPhase` class in `feature/model/` with custom properties
2. Create `NotifierProvider` with `Notifier` extending `ViewPhaseAdapter` mixin
3. Use `ViewModelMixin` to add `runWithTransitions()` helper
4. Watch provider in widget with `ref.watch()`

### Running Tests During Development
- Full test suite: `flutter test`
- Single test: `flutter test test/features/search/`
- Watch mode: `flutter test --watch`
- Coverage: `very_good test --coverage`

## Notes for Future Development

See [README.md](README.md) for planned enhancements:
- Form data request support
- API authorization/token refresh handling
- Android monochrome icon support
