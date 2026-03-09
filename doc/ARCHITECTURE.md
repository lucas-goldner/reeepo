# Reeepo App Architecture Guide

A comprehensive guide to the Reeepo Flutter application's architecture, organized by features and layers.

## Table of Contents

1. [High-Level Architecture](#high-level-architecture)
2. [Project Structure](#project-structure)
3. [Features Overview](#features-overview)
4. [Core Services & Utilities](#core-services--utilities)
5. [Architectural Patterns](#architectural-patterns)
6. [Data Flow Examples](#data-flow-examples)
7. [State Management](#state-management)

---

## High-Level Architecture

### Clean Architecture Layers

```
┌─────────────────────────────────────┐
│   Presentation Layer (Views/UI)     │ (SearchScreen, RepoDetailScreen, etc.)
├─────────────────────────────────────┤
│   State Management Layer (ViewModels)│ (SearchViewModel, RepoDetailViewModel)
├─────────────────────────────────────┤
│   Business Logic Layer (Facades)     │ (SearchFacade, RepoDetailFacade)
├─────────────────────────────────────┤
│   State Storage Layer (Stores)       │ (RepositoriesStore, RepoDetailStore)
├─────────────────────────────────────┤
│   Data Layer (API Requests)          │ (RepositorySearchAPIRequest)
├─────────────────────────────────────┤
│   Network Layer (HTTP Client)        │ (ApiClientImpl)
└─────────────────────────────────────┘
```

### Technology Stack

- **State Management:** Riverpod + Flutter Hooks
- **HTTP Client:** Custom `ApiClient` with `http` package
- **Local Storage:** SharedPreferences
- **Localization:** intl package
- **Testing:** Patrol (E2E), Flutter Test (Unit/Widget)

---

## Project Structure

```
lib/
├── main.dart                          # App entry point
├── core/                              # Shared utilities and services
│   ├── application/                   # Dependency injection & config
│   │   ├── api_client_provider.dart
│   │   └── shared_preferences_provider.dart
│   ├── http/                          # HTTP client abstraction
│   │   ├── client/
│   │   │   ├── api_client.dart       # Interface
│   │   │   └── api_client_impl.dart  # Implementation
│   │   └── model/
│   │       ├── api_request.dart
│   │       ├── http_method.dart
│   │       └── no_response_api_request.dart
│   ├── model/                         # Core domain & state models
│   │   ├── repository.dart
│   │   ├── view_phase.dart
│   │   ├── view_stage.dart
│   │   ├── view_model_mixin.dart
│   │   └── app_init_deps.dart
│   ├── store/                         # In-memory state stores
│   │   └── repositories_store.dart
│   ├── theme/                         # UI Theme
│   │   ├── app_theme.dart
│   │   └── app_gradients.dart
│   ├── extensions/                    # Dart extensions
│   │   └── ctx_ex.dart
│   ├── controllers/                   # Shared controllers
│   │   └── bottom_bar_controller.dart
│   ├── widgets/                       # Reusable UI components
│   │   ├── bottom_bar.dart
│   │   ├── gradient_box.dart
│   │   ├── shimmer_box.dart
│   │   └── dimensions.dart
│   ├── view/                          # Root view
│   │   └── root_screen.dart
│   ├── viewmodel/                     # Base ViewModel structures
│   ├── constants.dart
│   └── flavors.dart                   # Build flavor configuration
├── features/                          # Feature modules
│   ├── search/                        # Search repositories feature
│   │   ├── viewmodel/
│   │   │   └── search_view_model.dart
│   │   ├── facade/
│   │   │   └── search_facade.dart
│   │   ├── view/
│   │   │   └── search_screen.dart
│   │   ├── widgets/
│   │   │   ├── search_bar.dart
│   │   │   ├── search_repositories_list.dart
│   │   │   ├── search_list_tile.dart
│   │   │   ├── search_repositories_empty.dart
│   │   │   ├── search_repositories_shimmer.dart
│   │   │   └── scroll_detector.dart
│   │   ├── model/
│   │   │   └── fetch_strategy.dart
│   │   ├── request/
│   │   │   └── repository_search_api_request.dart
│   │   ├── hooks/
│   │   │   └── use_debouncer.dart
│   │   └── navigation/
│   │       └── search_navigator.dart
│   ├── repo_detail/                   # Repository detail feature
│   │   ├── viewmodel/
│   │   │   └── repo_detail_view_model.dart
│   │   ├── facade/
│   │   │   └── repo_detail_facade.dart
│   │   ├── view/
│   │   │   └── repo_detail_screen.dart
│   │   ├── widgets/
│   │   │   ├── repo_avatar.dart
│   │   │   ├── stat_card.dart
│   │   │   ├── detail_item.dart
│   │   │   └── repo_detail_shimmer.dart
│   │   ├── model/
│   │   │   ├── repo_detail.dart
│   │   │   └── repo_detail_view_phase.dart
│   │   ├── request/
│   │   │   └── repo_detail_api_request.dart
│   │   ├── store/
│   │   │   └── repo_detail_store.dart
│   │   └── navigation/
│   │       └── repo_detail_navigator.dart
│   └── favorites/                     # Favorites management feature
│       ├── viewmodel/
│       │   └── favorites_view_model.dart
│       ├── facade/
│       │   └── favorites_facade.dart
│       ├── view/
│       │   └── favorites_screen.dart
│       ├── widgets/
│       │   ├── favorites_list.dart
│       │   ├── favorites_list_tile.dart
│       │   └── favorites_empty.dart
│       ├── store/
│       │   └── favorites_store.dart
│       └── navigation/
│           └── favorites_navigator.dart
└── l10n/                              # Localization
    ├── app_localizations.dart
    ├── app_localizations_en.dart
    ├── app_localizations_ja.dart
    ├── app_en.arb
    └── app_ja.arb
```

---

## Features Overview

### 1. Search Feature

**Purpose:** Search for GitHub repositories by query with pagination support.

#### Files & Responsibilities

| File                                 | Responsibility                                                                          |
| ------------------------------------ | --------------------------------------------------------------------------------------- |
| `search_view_model.dart`             | Manages search state (query, page, phases), exposes `search()` and `loadMore()` methods |
| `search_facade.dart`                 | Orchestrates API calls, updates stores, coordinates with other features                 |
| `search_screen.dart`                 | Main UI, displays search bar + results/empty/loading states, detects bottom scroll      |
| `search_repositories_list.dart`      | Scrollable list of repositories, infinite pagination                                    |
| `search_list_tile.dart`              | Individual repository item with tap navigation                                          |
| `repository_search_api_request.dart` | GitHub API `/search/repositories` request definition                                    |
| `fetch_strategy.dart`                | Distinguishes between initial fetch vs pagination fetch                                 |
| `use_debouncer.dart`                 | Custom hook, debounces search input by 1 second                                         |
| `search_navigator.dart`              | Navigation to repo detail when tapping a repository                                     |

#### State Management

```dart
// SearchPhase extends ViewPhaseAdapter with:
// - ViewPhaseAdapterInitializing (tracking first load)
// - ViewPhaseAdapterFetching (tracking search requests)
// - ViewPhaseAdapterPaging (tracking pagination loads)
@immutable
final class SearchPhase {
  final int currentPage;        // Current pagination page
  final String currentQuery;    // Current search query
  final Set<ViewStage> stages;  // Loading states
}
```

#### Data Flow

1. User types in SearchBar
2. `useDebouncer` delays input 1 second
3. `SearchViewModel.search(query)` called
4. `SearchFacade.searchRepositories()` executes:
   - Sets fetch transition
   - Clears old results from `RepositoriesStore`
   - Calls GitHub API
   - Adds new results to store
5. UI rebuilds showing results

#### Key Methods

```dart
Future<void> search({required String query})
Future<void> loadMore({required String query})
```

---

### 2. Repository Detail Feature

**Purpose:** Display comprehensive information about a single repository with favorite toggle.

#### Files & Responsibilities

| File                           | Responsibility                                                                  |
| ------------------------------ | ------------------------------------------------------------------------------- |
| `repo_detail_view_model.dart`  | Manages repo detail state, initializes data load, delegates to facade           |
| `repo_detail_facade.dart`      | Fetches repo details from API, updates stores, manages favorite state           |
| `repo_detail_screen.dart`      | Displays repository metadata (stars, forks, language, license), favorite button |
| `repo_avatar.dart`             | Owner avatar with link to owner                                                 |
| `stat_card.dart`               | Displays metrics like stars, forks, watchers                                    |
| `detail_item.dart`             | Key-value information display                                                   |
| `repo_detail_api_request.dart` | GitHub API `/repos/{owner}/{repo}` request                                      |
| `repo_detail_store.dart`       | Caches fetched repository details                                               |

#### State Management

```dart
// RepoDetailPhase extends ViewPhaseAdapter with:
// - ViewPhaseAdapterInitializing (first load tracking)
// - ViewPhaseAdapterFetching (API call tracking)
final class RepoDetailPhase {
  final RepoDetailId? repositoryId;  // Currently viewed repo ID
  final Set<ViewStage> stages;
}
```

#### Data Model

```dart
class RepoDetail {
  final String name;
  final String description;
  final int stars;        // Watchers count
  final int forks;
  final String language;  // Primary language
  final String license;   // License name
  final String ownerName;
  final String ownerAvatarUrl;
  // ... more fields
}
```

#### Data Flow

1. User taps repository from search results
2. `RepoDetailScreen` initializes with repository ID
3. `RepoDetailViewModel.initState()` checks cached data:
   - If in `repoDetailProvider`, use cached detail
   - If in `favoriteProvider`, use favorite data
   - Otherwise, fetch from API
4. `RepoDetailFacade.fetchDetails()` calls GitHub API
5. Response stored in `RepoDetailStore`
6. UI displays rich metadata
7. User can toggle favorite (updates `FavoritesStore`)

---

### 3. Favorites Feature

**Purpose:** Manage user's favorite repositories with persistent storage.

#### Files & Responsibilities

| File                        | Responsibility                                           |
| --------------------------- | -------------------------------------------------------- |
| `favorites_view_model.dart` | Manages favorite state, exposes add/remove/clear methods |
| `favorites_facade.dart`     | Reads/writes favorites to SharedPreferences              |
| `favorites_screen.dart`     | Displays list of favorited repositories                  |
| `favorites_list.dart`       | Scrollable list of favorite repositories                 |
| `favorites_list_tile.dart`  | Individual favorite item with delete callback            |
| `favorites_store.dart`      | In-memory cache of favorite repositories                 |

#### State Management

```dart
// FavoritesPhase extends ViewPhaseAdapter
// Stores current list of favorited repositories
final class FavoritesPhase {
  final List<Repository> favorites;  // Favorited repos
  final Set<ViewStage> stages;       // Loading states
}
```

#### Persistence Flow

1. User taps star icon on RepoDetail
2. `FavoritesViewModel.addFavorite(RepoDetail)` called
3. Updates `FavoritesStore` in-memory state
4. `FavoritesFacade.persistFavorites()` serializes to JSON
5. Saves to SharedPreferences under key `'favorites'`
6. On app restart, `RootViewModel.initState()` reloads favorites

#### Key Methods

```dart
Future<void> addFavorite(RepoDetail detail)
Future<void> removeFavorite(Repository repository)
Future<void> clearAllFavorites()
```

---

## Core Services & Utilities

### HTTP Client Layer

#### Architecture

```
ApiRequest<T> (abstract base)
    ↓
ApiClient (interface)
    ↓
ApiClientImpl (concrete)
    ↓
http.Client (HTTP transport)
```

#### Creating API Requests

All API requests must extend `ApiRequest<T>`:

```dart
class RepositorySearchAPIRequest extends ApiRequest<List<Repository>> {
  RepositorySearchAPIRequest(this.query, this.page);

  final String query;
  final int page;

  @override
  String get path => '/search/repositories';

  @override
  HttpMethod get method => HttpMethod.get;

  @override
  Map<String, String> get headers => {'Accept': 'application/vnd.github.v3+json'};

  @override
  Map<String, dynamic> get data => {}; // Body for POST/PATCH/PUT

  @override
  Map<String, String> get parameters => {
    'q': query,
    'page': page.toString(),
    'per_page': '30',
  };

  @override
  List<Repository> parse(http.Response response) {
    // Decode JSON and convert to model
    final json = jsonDecode(response.body);
    return (json['items'] as List)
        .map((item) => Repository.fromJson(item))
        .toList();
  }
}
```

#### Using the Client

```dart
final apiClient = ref.watch(apiClientProvider);
final response = await apiClient.sendRequest(RepositorySearchAPIRequest(query, page));
```

### Dependency Injection (Providers)

Key global providers:

```dart
// HTTP Client
final httpClientProvider = Provider<http.Client>((ref) => http.Client());
final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClientImpl(
    httpClient: ref.watch(httpClientProvider),
    baseUrl: ApiConstants.baseUrl,
  );
});

// SharedPreferences
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError(); // Overridden at app startup
});
```

### State Management - ViewPhase System

#### Core Concept

Complex UI states are represented as immutable `ViewPhase` objects that track multiple concurrent operations.

#### ViewStage Enum

```dart
enum ViewStage {
  initializing,    // First load
  fetching,        // Active data fetch
  paging,          // Loading more data
  submitting,      // Form submission
  success,         // Operation completed
  error,           // Error occurred
}
```

#### ViewPhase Base Classes

```dart
// Base class with stage tracking
abstract class ViewPhaseAdapter<T> extends ViewPhase {
  final Set<ViewStage> stages;

  bool get isInitializing => stages.contains(ViewStage.initializing);
  bool get isFetching => stages.contains(ViewStage.fetching);
  bool get isPaging => stages.contains(ViewStage.paging);
  bool get isError => stages.contains(ViewStage.error);
}

// Mixins provide stage-specific transitions
mixin ViewPhaseAdapterInitializing<T> {
  StateTransitionSet<T> initializing();
}

mixin ViewPhaseAdapterFetching<T> {
  StateTransitionSet<T> fetch();
}

mixin ViewPhaseAdapterPaging<T> {
  StateTransitionSet<T> paging();
}
```

#### ViewModelMixin

Provides helpers for running async operations with automatic state transitions:

```dart
class SearchViewModel extends Notifier<SearchPhase> with ViewModelMixin<SearchPhase> {
  Future<void> search(String query) async {
    // Automatically handles: start transition → await operation → end transition
    await runWithTransitions(_transitions.fetch(), () async {
      await SearchFacade.searchRepositories(
        ref: ref,
        query: query,
        page: 1,
      );
    });
  }
}
```

### In-Memory Stores

Stores cache data within a single app session:

```dart
// Global repository cache
final repositoriesStoreProvider =
    NotifierProvider<RepositoriesStore, Map<RepositoryId, Repository>>(
      RepositoriesStore.new,
    );

class RepositoriesStore extends Notifier<Map<RepositoryId, Repository>> {
  @override
  Map<RepositoryId, Repository> build() => {};

  void set(Repository repository) {
    state = {...state, repository.id: repository};
  }

  void add(List<Repository> repositories) {
    final newState = <RepositoryId, Repository>{...state};
    for (final repo in repositories) {
      newState[repo.id] = repo;
    }
    state = newState;
  }
}

// Access individual repository
final repositoryProvider = Provider.family<Repository?, RepositoryId>((
  ref,
  repositoryId,
) {
  final repositories = ref.watch(repositoriesStoreProvider);
  return repositories[repositoryId];
});
```

### Theme System

```dart
class AppTheme {
  static ThemeData get lightTheme => ThemeData(
    brightness: Brightness.light,
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.light,
    ),
  );

  static ThemeData get darkTheme => ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.dark,
    ),
  );
}

// Gradients for UI backgrounds
class AppGradients {
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF6366F1), Color(0xFF3B82F6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
```

### Localization

Supports multiple languages via ARB files and generated localizations:

```dart
// Usage in UI
Text(AppLocalizations.of(context).searchLabel);

// Defined in: lib/l10n/app_en.arb, app_ja.arb
```

---

## Architectural Patterns

### 1. Clean Architecture with Riverpod

Each feature follows strict layer separation:

```
View (UI)
  ↓ watches Notifier
ViewModel (Riverpod Notifier)
  ↓ calls
Facade (Business Logic)
  ↓ updates
Store (In-Memory Cache)
  ↓ uses
ApiRequest (Data Layer)
  ↓ uses
ApiClient (Network)
```

### 2. State Management Pattern

ViewModels use a consistent pattern:

```dart
class MyViewModel extends Notifier<MyPhase> with ViewModelMixin<MyPhase> {
  @override
  MyPhase build() {
    // Initial state
    return MyPhase();
  }

  Future<void> doSomething() async {
    // Automatically manages loading states
    await runWithTransitions(_transitions.fetch(), () async {
      // Async operation
      await MyFacade.fetchData(ref: ref);
    });
  }
}
```

### 3. Sealed Classes for Type Safety

```dart
sealed class FetchStrategy {
  const FetchStrategy();

  factory FetchStrategy.init() => const _InitStrategy();
  factory FetchStrategy.more() => const _MoreStrategy();
}

final class _InitStrategy extends FetchStrategy {
  const _InitStrategy();
}

final class _MoreStrategy extends FetchStrategy {
  const _MoreStrategy();
}

// Usage
switch (strategy) {
  case _InitStrategy():
    // First fetch
  case _MoreStrategy():
    // Load more
}
```

### 4. Extension Types for Type Safety

```dart
extension type RepositoryId(String value) {
  // Prevents accidentally using String where RepositoryId is expected
}

// Usage
final repo = repositories[RepositoryId('owner/name')];
```

### 5. Custom Hooks for Reusable Logic

```dart
// useDebouncer hook - debounces input with configurable delay
final debouncedQuery = useDebouncer(
  query,
  const Duration(seconds: 1),
  (value) => viewModel.search(value),
);
```

### 6. Family Providers for Keyed Access

```dart
// Access specific repository by ID
final repositoryProvider = Provider.family<Repository?, RepositoryId>((
  ref,
  repositoryId,
) {
  final repositories = ref.watch(repositoriesStoreProvider);
  return repositories[repositoryId];
});

// Usage
final repo = ref.watch(repositoryProvider(RepositoryId('owner/name')));
```

---

## Data Flow Examples

### User Flow 1: Search & View Details

```
SearchScreen
  └─ searchBar input
       └─ useDebouncer (1 second delay)
            └─ SearchViewModel.search(query)
                 └─ SearchFacade.searchRepositories()
                      ├─ RepositoriesStore.clear()
                      ├─ ApiClientImpl.sendRequest(RepositorySearchAPIRequest)
                      │    └─ GitHub API response
                      └─ RepositoriesStore.add(results)

SearchRepositoriesList
  └─ ref.watch(repositoriesStoreProvider)
       └─ Display repositories

SearchListTile (on tap)
  └─ SearchNavigator.toDetails(repositoryId)
       └─ RepoDetailScreen
            └─ RepoDetailViewModel.initState()
                 ├─ Check repositoryProvider (cached search data)
                 └─ If not cached, fetch via RepoDetailFacade
                      └─ Store in RepoDetailStore
```

### User Flow 2: Add to Favorites

```
RepoDetailScreen
  └─ Star icon (on tap)
       └─ FavoritesViewModel.addFavorite(repoDetail)
            └─ FavoritesStore.add(repoDetail)
                 └─ FavoritesFacade.persistFavorites()
                      └─ Serialize to JSON
                           └─ SharedPreferences.setString('favorites', json)
```

### User Flow 3: App Startup

```
main.dart
  └─ App initialization
       └─ SharedPreferences.getInstance()
            └─ RootViewModel.initState()
                 └─ FavoritesViewModel.loadSavedFavorites()
                      ├─ Read SharedPreferences ('favorites' key)
                      ├─ Deserialize JSON to List<Repository>
                      └─ FavoritesStore.setFavorites(list)
                           └─ FavoritesScreen can display on open
```

---

## State Management Deep Dive

### ViewPhase Composition

Features create custom ViewPhase classes by mixing ViewPhaseAdapter with operation-specific mixins:

```dart
@immutable
final class SearchPhase extends ViewPhaseAdapter<SearchPhase>
    with
        ViewPhaseAdapterInitializing<SearchPhase>,  // Tracks first load
        ViewPhaseAdapterFetching<SearchPhase>,      // Tracks search API calls
        ViewPhaseAdapterPaging<SearchPhase>         // Tracks pagination loads
{
  SearchPhase({
    Set<ViewStage> stages = const {ViewStage.initializing},
    this.currentPage = 1,
    this.currentQuery = '',
  }) : super.from(stages);

  final int currentPage;
  final String currentQuery;

  // Helper methods for creating new states
  SearchPhase withPage(int page) => SearchPhase(
    stages: stages,
    currentPage: page,
    currentQuery: currentQuery,
  );

  SearchPhase withQuery(String query) => SearchPhase(
    stages: stages,
    currentPage: currentPage,
    currentQuery: query,
  );
}
```

### State Transitions

Transitions are paired start/end operations:

```dart
const _transitions = ViewPhaseTransitionFactory<SearchPhase>();

// Usage
await runWithTransitions(_transitions.fetch(), () async {
  // Automatically:
  // 1. Adds ViewStage.fetching to state
  // 2. Awaits the async operation
  // 3. Removes ViewStage.fetching and adds ViewStage.success
  //    OR removes ViewStage.fetching and adds ViewStage.error
  await SearchFacade.searchRepositories(...);
});
```

### In UI

```dart
final searchPhase = ref.watch(searchViewModelProvider);

if (searchPhase.isInitializing) {
  return SearchRepositoriesShimmer();
} else if (searchPhase.isFetching && searchPhase.currentQuery.isEmpty) {
  return SearchRepositoriesShimmer();
} else if (searchPhase.hasError) {
  return SearchRepositoriesError(
    onRetry: () => viewModel.search(searchPhase.currentQuery),
  );
} else if (searchPhase.results.isEmpty) {
  return SearchRepositoriesEmpty();
} else {
  return SearchRepositoriesList(repositories: searchPhase.results);
}
```

---

## Summary

The Reeepo app demonstrates a well-structured Flutter architecture with:

✅ **Clean separation of concerns** - Each layer has a single responsibility
✅ **Type-safe patterns** - Extension types and sealed classes prevent errors
✅ **Reusable state management** - ViewPhaseAdapter and ViewModelMixin eliminate boilerplate
✅ **Composable features** - Features are self-contained but share core services
✅ **Persistent storage** - Favorites persist across app restarts
✅ **Responsive UI** - Loading states, pagination, and error handling throughout
✅ **Internationalization** - Multi-language support via ARB files

This architecture scales well for adding new features while maintaining code quality and consistency.
