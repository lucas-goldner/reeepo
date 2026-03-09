# Getting Started with Reeepo

A quick guide to get up and running with the Reeepo project.

## Table of Contents

1. [Prerequisites](#prerequisites)
2. [Initial Setup](#initial-setup)
3. [First Run](#first-run)
4. [Common Commands](#common-commands)
5. [Understanding the Code](#understanding-the-code)
6. [Making Changes](#making-changes)
7. [Running Tests](#running-tests)
8. [Useful Tips](#useful-tips)

---

## Prerequisites

### System Setup

```bash
# Check Flutter installation
flutter doctor

# Output should show:
# [✓] Flutter (Channel stable, ...)
# [✓] Android Studio
# [✓] VS Code (optional)
# [✓] Xcode (macOS/iOS only)
```

### Verify Versions

```bash
flutter --version
dart --version
```

Requirements:

- Flutter: 3.10.0+
- Dart: 3.10.0+
- Android SDK: API 21+
- iOS: 12.0+ (for iOS development)

### Optional: Install Development Tools

**Patrol CLI (for E2E testing)**

```bash
dart pub global activate patrol
patrol --version
```

See [Patrol Setup Documentation](https://patrol.leancode.co/documentation#setup) for detailed configuration.

**Very Good CLI (for testing & linting)**

```bash
dart pub global activate very_good_cli
very_good --version
```

See [Very Good CLI Package](https://pub.dev/packages/very_good_cli) for details.

These tools are optional but recommended for testing and code quality checks.

---

## Initial Setup

### 1. Clone Repository

```bash
git clone <repository-url>
cd reeepo
```

### 2. Install Dependencies

```bash
flutter pub get
```

This command:

- Downloads all dependencies from pubspec.yaml
- Resolves package versions
- Prepares native code for Android/iOS

### 3. Verify Setup

```bash
flutter analyze
```

You should see:

```
No issues found!
```

### 4. Check Available Devices

```bash
flutter devices
```

Output example:

```
3 connected devices:
Pixel 7 (mobile)           • emulator-5554  • android-x64  • Android 13
iPhone 14 Pro (mobile)     • ios-device     • ios          • iOS 16.0
Chrome (web)               • chrome         • web          • Chrome 120
```

---

## First Run

### Run on Android/iOS Device

```bash
# Development flavor (recommended for first run)
flutter run --flavor dev

# Production flavor
flutter run --flavor prod
```

What happens:

1. Code is compiled (takes ~1-2 minutes on first run)
2. App is installed on device/emulator
3. App launches and hot reload is enabled
4. Terminal shows debug output

### Hot Reload

While the app is running, you can make changes and hot reload:

```
# In terminal where app is running
r     # Hot reload (keeps state)
R     # Hot restart (full restart)
q     # Quit
h     # Show help
d     # Detach
```

---

## Common Commands

### Development

```bash
# Run app
flutter run --flavor dev

# Run with verbose output (debug info)
flutter run --flavor dev -v

# Run on specific device
flutter run --flavor dev -d <device-name>

# Get dependencies
flutter pub get

# Upgrade dependencies
flutter pub upgrade
```

### Code Quality

```bash
# Check for issues
flutter analyze

# Format code
dart format lib test

# Check formatting without changing
dart format --set-exit-if-changed lib test

# Generate coverage report
very_good test --coverage
```

### Testing

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/features/search/

# Watch mode (re-runs on file change)
flutter test --watch

# E2E tests
patrol test -t patrol_test/ --flavor dev
```

---

## Understanding the Code

### App Structure

The app is organized into **three main features**:

#### 1. Search Feature

**Location:** `lib/features/search/`

Allows users to search for GitHub repositories.

```
SearchScreen (UI)
  └─ SearchViewModel (State)
      └─ SearchFacade (Business Logic)
          └─ RepositorySearchAPIRequest (API)
```

**Key files:**

- `search_view_model.dart` - State management
- `search_facade.dart` - Business logic
- `search_screen.dart` - Main UI
- `repository_search_api_request.dart` - API request

#### 2. Repository Detail Feature

**Location:** `lib/features/repo_detail/`

Shows detailed information about a repository.

**Key files:**

- `repo_detail_view_model.dart` - State
- `repo_detail_facade.dart` - Logic
- `repo_detail_screen.dart` - UI
- `repo_detail_api_request.dart` - API request

#### 3. Favorites Feature

**Location:** `lib/features/favorites/`

Manages favorite repositories (persisted locally).

**Key files:**

- `favorites_view_model.dart` - State
- `favorites_facade.dart` - Persistence logic
- `favorites_screen.dart` - UI
- `favorites_store.dart` - Local cache

### Core Services

**Location:** `lib/core/`

Shared utilities used by all features:

```
core/
├── http/              # HTTP client for API calls
├── model/             # Shared data models
├── store/             # In-memory caches
├── application/       # Dependency injection
├── theme/             # UI themes
└── widgets/           # Reusable UI components
```

### Important Concepts

#### ViewPhase (State Management)

Every feature has a custom state class extending `ViewPhaseAdapter`:

```dart
// Example: SearchPhase
final class SearchPhase extends ViewPhaseAdapter<SearchPhase> {
  final int currentPage;
  final String currentQuery;
  final Set<ViewStage> stages;  // Loading states
}
```

**Stages:**

- `initializing` - First load
- `fetching` - API request in progress
- `paging` - Loading more results
- `error` - Operation failed
- `success` - Operation completed

**In UI:**

```dart
final phase = ref.watch(searchViewModelProvider);

if (phase.isInitializing) {
  // Show loading skeleton
} else if (phase.hasError) {
  // Show error message
} else if (phase.isFetching) {
  // Show progress indicator
} else {
  // Show results
}
```

#### Providers (Riverpod)

The app uses Riverpod for state management:

```dart
// Create a provider
final myProvider = NotifierProvider<MyViewModel, MyState>(
  MyViewModel.new,
);

// Use in widget
final state = ref.watch(myProvider);

// Modify state
ref.read(myProvider.notifier).doSomething();
```

#### Facades

Business logic lives in facade classes:

```dart
abstract final class SearchFacade {
  static Future<void> searchRepositories({
    required WidgetRef ref,
    required String query,
  }) async {
    // Handle API call
    // Update stores
    // Manage state
  }
}
```

---

## Making Changes

### Adding a Simple UI Change

1. Find the widget file: `lib/features/<feature>/view/` or `lib/features/<feature>/widgets/`
2. Edit the widget
3. Save file
4. Hot reload (press `r` in terminal)
5. See changes immediately

### Adding an API Call

1. Create request in `lib/features/<feature>/request/`:

```dart
class MyRequest extends ApiRequest<MyResponse> {
  @override
  String get path => '/api/endpoint';

  @override
  HttpMethod get method => HttpMethod.get;

  // ... implement other required properties

  @override
  MyResponse parse(http.Response response) {
    // Convert response to MyResponse
  }
}
```

2. Use in facade:

```dart
final apiClient = ref.read(apiClientProvider);
final result = await apiClient.sendRequest(MyRequest());
```

### Adding State

1. Create/update ViewModel in `lib/features/<feature>/viewmodel/`:

```dart
class MyViewModel extends Notifier<MyState> with ViewModelMixin<MyState> {
  @override
  MyState build() => MyState();

  Future<void> doSomething() async {
    // State changes with automatic loading state management
    await runWithTransitions(_transitions.fetch(), () async {
      await MyFacade.fetchData(ref: ref);
    });
  }
}
```

2. Watch in widget:

```dart
final state = ref.watch(myViewModelProvider);
```

### Adding a Widget

1. Create file in `lib/features/<feature>/widgets/`
2. Extend `StatelessWidget` or `HookConsumerWidget`
3. Implement build method
4. Use in feature's screen

---

## Running Tests

### Unit Tests

```bash
# Run all tests
flutter test

# Run specific feature tests
flutter test test/features/search/

# Run single test file
flutter test test/features/search/viewmodel/search_view_model_test.dart
```

### Widget Tests

```bash
# Widget tests are in test/features/<feature>/view/
flutter test test/features/search/view/
```

### E2E Tests (Patrol)

**Requirements:**

- Patrol CLI installed: `dart pub global activate patrol`
- Emulator or physical device running
- See [Patrol Setup Documentation](https://patrol.leancode.co/documentation#setup)

```bash
# Run all E2E tests
patrol test -t patrol_test/ --flavor dev

# Run specific test
patrol test -t patrol_test/features/search/ --flavor dev

# List available devices
flutter devices
```

**Want to see it in action?** Check [doc/media/e2e_test_walkthrough.mov](../doc/media/e2e_test_walkthrough.mov) for a video demonstration of E2E tests running with Patrol.

### Coverage

```bash
# Generate coverage
very_good test --coverage

# View report (macOS)
open coverage/index.html
```

---

## Useful Tips

### Hot Reload Limitations

Hot reload preserves state but **cannot:**

- Change main() function
- Add/remove classes
- Change class hierarchies
- Change provider declarations

Use hot restart (R) for these cases.

### Debugging

```dart
// Print to console
debugPrint('message');

// Conditional logging
if (kDebugMode) {
  print('Debug only');
}

// Use debugger
// Set breakpoint and run with:
flutter run --flavor dev
```

### Organizing Imports

```bash
# Auto-format imports
dart format lib/ test/
```

### Finding Code

```bash
# Find file by name
find lib -name "*search*"

# Find code references
grep -r "SearchViewModel" lib/
```

### Understanding Errors

Most errors show:

1. **Error location** - File and line number
2. **Error message** - What went wrong
3. **Suggested fix** - How to fix it

Always read the error message carefully before searching online.

### Package Updates

```bash
# Check outdated packages
flutter pub outdated

# Upgrade specific package
flutter pub upgrade package_name

# Upgrade all
flutter pub upgrade

# Get exact versions
flutter pub get
```

---

## Next Steps

1. **Read Architecture Guide** - Understand the big picture
   - Open: [doc/ARCHITECTURE.md](../doc/ARCHITECTURE.md)

2. **Explore Features** - See detailed implementations
   - Open: [doc/FEATURES_DETAILED.md](../doc/FEATURES_DETAILED.md)

3. **Make Small Change** - Try editing a widget
   - Find: `lib/features/search/view/search_screen.dart`
   - Change: UI text or colors
   - Hot reload to see changes

4. **Run Tests** - Ensure everything works
   - Run: `flutter test`

5. **Try E2E Testing** - Write your first patrol test
   - See: `patrol_test/features/`

---

## Common Issues & Solutions

### Issue: "Device not found"

```bash
# List devices
flutter devices

# Start emulator if needed
emulator -avd <emulator-name>

# For iOS
open -a Simulator
```

### Issue: "Pub cache outdated"

```bash
flutter pub get
flutter clean
flutter pub get
```

### Issue: "Android build failed"

```bash
# Clean and rebuild
flutter clean
cd android && ./gradlew clean && cd ..
flutter run --flavor dev
```

### Issue: "Hot reload not working"

- Use Hot Restart instead: Press `R`
- If still broken: Stop app and run `flutter run --flavor dev` again

### Issue: "Cannot resolve import"

```bash
# Regenerate dependencies
flutter pub get

# Run build runner if needed
flutter pub run build_runner build
```

---

## Getting Help

1. **Check Documentation** - Read files in `doc/` folder
2. **Look at Existing Code** - Similar patterns exist
3. **Read Error Messages** - They're usually helpful
4. **Run Analyzer** - `flutter analyze` catches many issues
5. **Check Tests** - Tests show expected behavior

---

## Quick Reference Card

```bash
# Setup
flutter pub get

# Development
flutter run --flavor dev          # Run app
r                                 # Hot reload (in running app)
R                                 # Hot restart (in running app)

# Testing
flutter test                       # Run all tests
flutter test --watch             # Watch mode
patrol test -t patrol_test/ --flavor dev  # E2E tests

# Code Quality
flutter analyze                   # Check code
dart format lib test              # Format code
very_good test --coverage         # With coverage

# Cleanup
flutter clean                     # Clean build
flutter pub get                   # Get dependencies
```

Happy coding! 🚀
