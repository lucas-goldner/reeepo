# Quick Reference Guide - Reeepo

Fast lookup for commands, file locations, and common patterns.

## Setup & Installation

### Initial Setup

```bash
flutter pub get                           # Get dependencies
flutter doctor                            # Verify setup
```

### Optional Development Tools

```bash
dart pub global activate patrol           # Patrol CLI for E2E tests
dart pub global activate very_good_cli    # Very Good CLI for testing
```

**Documentation:**

- [Patrol CLI Setup](https://patrol.leancode.co/documentation#setup)
- [Very Good CLI](https://pub.dev/packages/very_good_cli)

---

## Development Commands

### Run App

```bash
flutter run --flavor dev          # Development
flutter run --flavor prod         # Production
flutter run --flavor dev -d <id>  # Specific device
flutter run --flavor dev -v       # Verbose
```

### Testing

```bash
flutter test                       # All tests
flutter test --watch             # Watch mode
flutter test test/features/search/     # Specific feature
flutter test -k "SearchViewModel" # Specific test
very_good test --coverage         # With coverage (requires Very Good CLI)
patrol test -t patrol_test/ --flavor dev  # E2E (requires Patrol CLI + device)
```

**Requirements:**

- **Unit/Widget Tests:** Built-in, no extra tools needed
- **Coverage:** `dart pub global activate very_good_cli`
- **E2E Tests:**
  - `dart pub global activate patrol`
  - Emulator or physical device running
  - See [Patrol Setup](https://patrol.leancode.co/documentation#setup)
  - **Video Demo:** [media/e2e_test_walkthrough.mov](media/e2e_test_walkthrough.mov)

### Code Quality

```bash
flutter analyze                   # Check issues
dart format lib test              # Format code
dart format --set-exit-if-changed lib test  # Check format
flutter pub outdated              # Check packages
```

### Dependencies

```bash
flutter pub get                   # Get dependencies
flutter pub upgrade               # Upgrade all
flutter pub upgrade <package>     # Upgrade specific
flutter pub add <package>         # Add package
flutter pub remove <package>      # Remove package
```

### Build & Clean

```bash
flutter clean                     # Clean build
flutter pub get && flutter run    # Fresh start
flutter pub run build_runner build  # Code generation
```

### Hot Reload (while app running)

```
r     # Hot reload
R     # Hot restart
h     # Help
q     # Quit
d     # Detach
```

---

## File Locations by Feature

### Search Feature

```
lib/features/search/
├── viewmodel/search_view_model.dart       ⭐ State management
├── facade/search_facade.dart              ⭐ Business logic
├── view/search_screen.dart                ⭐ Main screen
├── widgets/
│   ├── search_bar.dart
│   ├── search_repositories_list.dart
│   ├── search_list_tile.dart
│   ├── search_repositories_empty.dart
│   ├── search_repositories_shimmer.dart
│   └── scroll_detector.dart
├── model/fetch_strategy.dart
├── request/repository_search_api_request.dart
├── hooks/use_debouncer.dart
└── navigation/search_navigator.dart
```

### Repository Detail Feature

```
lib/features/repo_detail/
├── viewmodel/repo_detail_view_model.dart  ⭐ State
├── facade/repo_detail_facade.dart         ⭐ Logic
├── view/repo_detail_screen.dart           ⭐ UI
├── widgets/
│   ├── repo_avatar.dart
│   ├── stat_card.dart
│   ├── detail_item.dart
│   └── repo_detail_shimmer.dart
├── model/
│   ├── repo_detail.dart
│   └── repo_detail_view_phase.dart
├── request/repo_detail_api_request.dart
├── store/repo_detail_store.dart
└── navigation/repo_detail_navigator.dart
```

### Favorites Feature

```
lib/features/favorites/
├── viewmodel/favorites_view_model.dart    ⭐ State
├── facade/favorites_facade.dart           ⭐ Logic
├── view/favorites_screen.dart             ⭐ UI
├── widgets/
│   ├── favorites_list.dart
│   ├── favorites_list_tile.dart
│   └── favorites_empty.dart
├── store/favorites_store.dart
└── navigation/favorites_navigator.dart
```

### Core Services

```
lib/core/
├── http/
│   ├── client/
│   │   ├── api_client.dart               # Interface
│   │   └── api_client_impl.dart          # Implementation
│   └── model/
│       ├── api_request.dart
│       └── http_method.dart
├── model/
│   ├── repository.dart                   # Main data model
│   ├── view_phase.dart                   # State base
│   ├── view_stage.dart                   # State enum
│   └── view_model_mixin.dart             # Helper mixin
├── application/
│   ├── api_client_provider.dart
│   └── shared_preferences_provider.dart
├── store/repositories_store.dart
├── theme/
│   ├── app_theme.dart
│   └── app_gradients.dart
├── widgets/
│   ├── bottom_bar.dart
│   ├── gradient_box.dart
│   ├── shimmer_box.dart
│   └── dimensions.dart
├── extensions/ctx_ex.dart
├── constants.dart
└── flavors.dart
```

### Tests

```
test/                              # Unit & widget tests
├── core/
├── features/
│   ├── search/
│   ├── repo_detail/
│   └── favorites/
└── helpers/

patrol_test/                       # E2E tests
├── features/
│   ├── search/
│   └── repo_detail/
├── robots/
└── test_bundle.dart
```

### Documentation

```
doc/
├── ARCHITECTURE.md                ⭐ Full architecture
├── FEATURES_DETAILED.md           ⭐ Feature breakdown
├── GETTING_STARTED.md             ⭐ For new developers
└── QUICK_REFERENCE.md             ⭐ This file
```

---

## Common Code Patterns

### Creating a ViewModel

```dart
// lib/features/my_feature/viewmodel/my_view_model.dart
final myViewModelProvider = NotifierProvider<MyViewModel, MyState>(
  MyViewModel.new,
);

const _transitions = ViewPhaseTransitionFactory<MyState>();

class MyViewModel extends Notifier<MyState>
    with ViewModelMixin<MyState> {
  @override
  MyState build() {
    return MyState();
  }

  Future<void> doSomething() async {
    await runWithTransitions(_transitions.fetch(), () async {
      // Async operation
      await MyFacade.doWork(ref: ref);
    });
  }
}
```

### Creating an API Request

```dart
// lib/features/my_feature/request/my_api_request.dart
class MyApiRequest extends ApiRequest<MyResponse> {
  const MyApiRequest({required this.id});

  final String id;

  @override
  String get path => '/api/endpoint/$id';

  @override
  HttpMethod get method => HttpMethod.get;

  @override
  Map<String, String> get headers => {
    'Accept': 'application/json',
  };

  @override
  Map<String, dynamic> get data => {};

  @override
  Map<String, String> get parameters => {};

  @override
  MyResponse parse(http.Response response) {
    final json = jsonDecode(response.body);
    return MyResponse.fromJson(json);
  }
}
```

### Creating a Facade

```dart
// lib/features/my_feature/facade/my_facade.dart
abstract final class MyFacade {
  static Future<void> fetchData({
    required WidgetRef ref,
    required String query,
  }) async {
    final apiClient = ref.read(apiClientProvider);
    final store = ref.read(myStoreProvider.notifier);

    try {
      final result = await apiClient.sendRequest(MyApiRequest(id: query));
      store.set(result);
    } catch (e) {
      rethrow;
    }
  }
}
```

### Creating a Screen

```dart
// lib/features/my_feature/view/my_screen.dart
class MyScreen extends HookConsumerWidget {
  const MyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(myViewModelProvider);
    final viewModel = ref.read(myViewModelProvider.notifier);

    useEffect(() {
      viewModel.initState();
      return null;
    }, []);

    if (state.isFetching) {
      return const Center(child: CircularProgressIndicator());
    }

    return Scaffold(
      appBar: AppBar(title: const Text('My Feature')),
      body: const Center(child: Text('Hello')),
    );
  }
}
```

### Using a Store

```dart
// Access
final data = ref.watch(myStoreProvider);

// Modify
ref.read(myStoreProvider.notifier).update(newData);

// Watch specific item
final item = ref.watch(
  myStoreProvider.select((store) => store[id]),
);
```

### Custom Widget

```dart
class MyWidget extends StatelessWidget {
  const MyWidget({
    required this.label,
    this.onTap,
    Key? key,
  }) : super(key: key);

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Text(label),
      ),
    );
  }
}
```

---

## State Phases Quick Reference

### ViewStage Enum

```dart
enum ViewStage {
  initializing,    // First load
  fetching,        // API call
  paging,          // Load more
  submitting,      // Form submit
  success,         // Done
  error,           // Failed
}
```

### Checking State in UI

```dart
final phase = ref.watch(myViewModelProvider);

if (phase.isInitializing) { }     // First load
if (phase.isFetching) { }         // API in progress
if (phase.isPaging) { }           // Loading more
if (phase.isSubmitting) { }       // Form submitting
if (phase.isSuccess) { }          // Done successfully
if (phase.hasError) { }           // Error state
```

### Creating Custom Phase

```dart
@immutable
final class MyPhase extends ViewPhaseAdapter<MyPhase>
    with
        ViewPhaseAdapterInitializing<MyPhase>,
        ViewPhaseAdapterFetching<MyPhase> {
  MyPhase({
    Set<ViewStage> stages = const {ViewStage.initializing},
    this.customData = '',
  }) : super.from(stages);

  final String customData;

  MyPhase copyWith({
    Set<ViewStage>? stages,
    String? customData,
  }) {
    return MyPhase(
      stages: stages ?? this.stages,
      customData: customData ?? this.customData,
    );
  }
}
```

---

## Riverpod Patterns

### Provider Types

```dart
// Read-only computed value
final myProvider = Provider<MyType>((ref) => MyType());

// Mutable state
final myNotifierProvider = NotifierProvider<MyNotifier, MyState>(
  MyNotifier.new,
);

// With parameter (family)
final myFamilyProvider = Provider.family<MyType, String>((ref, id) {
  return MyType(id);
});

// Async operation
final myAsyncProvider = FutureProvider<MyType>((ref) async {
  return await fetchData();
});

// Stream
final myStreamProvider = StreamProvider<MyType>((ref) {
  return myStream();
});
```

### Watching Providers

```dart
// Watch entire state
final state = ref.watch(myProvider);

// Watch and select (partial)
final item = ref.watch(
  myProvider.select((state) => state.items[0]),
);

// Watch notifier
final notifier = ref.read(myProvider.notifier);

// Multiple providers
final (state1, state2) = ref.watch((
  myProvider1,
  myProvider2,
));
```

---

## HTTP Methods

```dart
enum HttpMethod {
  get,      // Fetch data
  post,     // Create resource
  patch,    // Partial update
  put,      // Full replacement
  delete,   // Remove resource
}
```

---

## Important Constants

### API

```dart
// lib/core/constants.dart
const baseUrl = 'https://api.github.com';
const acceptHeader = 'application/vnd.github.v3+json';
```

### Build Flavors

```dart
// lib/core/flavors.dart
Flavor.dev      // Development
Flavor.prod     // Production
```

### Storage Keys

```dart
const favoritesKey = 'favorites';  // SharedPreferences key
```

---

## Keyboard Shortcuts (Terminal)

While app is running:

```
r    Hot reload
R    Hot restart
h    Show help
w    Dump widget tree
t    Dump render tree
L    Dump layer tree
S    Screenshot
U    Toggle display
q    Quit
d    Detach
```

---

## Testing Patterns

### Unit Test

```dart
test('description', () {
  final result = myFunction();
  expect(result, expectedValue);
});
```

### Widget Test

```dart
testWidgets('description', (WidgetTester tester) async {
  await tester.pumpWidget(const MyWidget());
  expect(find.text('Label'), findsOneWidget);
});
```

### Mock Provider

```dart
final mockProvider = myProvider.overrideWithValue(mockValue);

testWidgets('test', (WidgetTester tester) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [mockProvider],
      child: const MyWidget(),
    ),
  );
});
```

### E2E Test (Patrol)

```dart
// patrol_test/features/search/search_test.dart
import 'package:patrol/patrol.dart';

void main() {
  patrolTest('search for repositories', (PatrolTester $) async {
    // Launch app
    await $.pumpWidgetAndSettle(const MyApp());

    // Find and type in search field
    await $.enterText(find.byKey(const Key('searchInput')), 'flutter');

    // Wait for results
    await $.waitUntilVisible(find.byType(ListView));

    // Verify results shown
    expect(find.byType(ListTile), findsWidgets);
  });
}
```

**Note:** Requires Patrol CLI: `dart pub global activate patrol`

**Video Walkthrough:** See [media/e2e_test_walkthrough.mov](media/e2e_test_walkthrough.mov) for a demonstration of E2E tests running.

---

## Debugging Utilities

```dart
// Print to console
debugPrint('message');

// Conditional print
if (kDebugMode) print('debug only');

// Widget tree
debugDumpApp();

// Render tree
debugDumpRenderTree();

// Get widget info
Element element = find.byType(MyWidget).evaluate().first;
```

---

## Environment & Paths

### Configuration Files

```
pubspec.yaml              # Dependencies
analysis_options.yaml     # Linting rules
l10n.yaml                # Localization config
.gitignore               # Git ignore rules
```

### Important Directories

```
lib/                      # Source code
test/                     # Unit/widget tests
patrol_test/             # E2E tests
android/                 # Android native
ios/                     # iOS native
web/                     # Web build
doc/                     # Documentation
.github/workflows/       # CI/CD
```

---

## Tips & Tricks

### Quick Navigation

```bash
# Open in IDE
code .              # VS Code
open .              # Xcode/Finder

# Find files
find lib -name "*view_model*"
grep -r "SearchViewModel" lib/
```

### Performance

```bash
# Build for release
flutter build apk --flavor prod      # Android
flutter build ios --flavor prod      # iOS
flutter build web --release          # Web
```

### Debugging Network

```dart
// Enable verbose HTTP logging
httpClient.addEventListener((event) {
  debugPrint(event.toString());
});
```

### Time Tracking

```bash
# Track build time
flutter run --flavor dev --profile --trace-startup

# Analyze
flutter analyze --watch
```

---

## Checklists

### Before Committing

- [ ] `flutter analyze` passes
- [ ] `dart format` applied
- [ ] Tests pass
- [ ] Tested on device
- [ ] No debug prints left

### PR Checklist

- [ ] Branch from main
- [ ] All tests pass
- [ ] Documentation updated
- [ ] CLAUDE.md/doc files updated if relevant
- [ ] No breaking changes

### New Feature Checklist

- [ ] Created feature directory
- [ ] Added viewmodel
- [ ] Added facade
- [ ] Added screen
- [ ] Added widgets
- [ ] Added tests
- [ ] Documented code

---

## Links & Resources

### Official

- [Flutter Docs](https://flutter.dev/docs)
- [Dart Docs](https://dart.dev/guides)
- [Riverpod Docs](https://riverpod.dev)
- [GitHub API](https://docs.github.com/en/rest)

### Project Documentation

- [ARCHITECTURE.md](ARCHITECTURE.md) - Full architecture
- [FEATURES_DETAILED.md](FEATURES_DETAILED.md) - Feature details
- [GETTING_STARTED.md](GETTING_STARTED.md) - Getting started guide
- [../CLAUDE.md](../CLAUDE.md) - Claude Code guidance
- [../README.md](../README.md) - Main readme

---

Last Updated: March 2026
