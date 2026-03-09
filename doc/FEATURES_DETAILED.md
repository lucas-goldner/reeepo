# Reeepo Features - Detailed Implementation Guide

Detailed breakdown of each feature's implementation, dependencies, and integration points.

## Table of Contents

1. [Search Feature](#search-feature)
2. [Repository Detail Feature](#repository-detail-feature)
3. [Favorites Feature](#favorites-feature)
4. [Navigation Architecture](#navigation-architecture)

---

## Search Feature

### Overview

Allows users to search GitHub repositories with real-time search, debouncing, and infinite pagination support. Results are cached in `RepositoriesStore` for quick access.

### Directory Structure

```
lib/features/search/
├── viewmodel/
│   └── search_view_model.dart        # State and business methods
├── facade/
│   └── search_facade.dart            # API coordination
├── view/
│   └── search_screen.dart            # Main UI screen
├── widgets/
│   ├── search_bar.dart               # Input field
│   ├── search_repositories_list.dart  # Results list
│   ├── search_list_tile.dart         # Repository item
│   ├── search_repositories_empty.dart # Empty state
│   ├── search_repositories_shimmer.dart # Loading skeleton
│   └── scroll_detector.dart          # Bottom scroll detector
├── model/
│   └── fetch_strategy.dart           # Init vs more fetch
├── request/
│   └── repository_search_api_request.dart # API request definition
├── hooks/
│   └── use_debouncer.dart            # Input debouncing
└── navigation/
    └── search_navigator.dart         # Route handling
```

### State Management (SearchViewModel)

#### SearchPhase Definition

```dart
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
  }) : super.from(stages);

  final int currentPage;           // Current pagination page (1-based)
  final String currentQuery;       // Current search query
  // Inherited: Set<ViewStage> stages

  SearchPhase copyWith(Set<ViewStage> stages) {
    return SearchPhase(
      stages: stages,
      currentPage: currentPage,
      currentQuery: currentQuery,
    );
  }

  SearchPhase withPage(int page) {
    return SearchPhase(
      stages: stages,
      currentPage: page,
      currentQuery: currentQuery,
    );
  }

  SearchPhase withQuery(String query) {
    return SearchPhase(
      stages: stages,
      currentPage: currentPage,
      currentQuery: query,
    );
  }
}
```

#### Provider Definition

```dart
final searchViewModelProvider = NotifierProvider<SearchViewModel, SearchPhase>(
  SearchViewModel.new,
);
```

#### ViewModel Methods

```dart
class SearchViewModel extends Notifier<SearchPhase>
    with ViewModelMixin<SearchPhase> {
  @override
  SearchPhase build() {
    return SearchPhase();
  }

  Future<void> search({required String query}) async {
    state = state.withQuery(query).withPage(1);
    await runWithTransitions(_transitions.fetch(), () async {
      await SearchFacade.searchRepositories(
        ref: ref,
        query: query,
        page: 1,
        strategy: FetchStrategy.init(),
      );
    });
  }

  Future<void> loadMore({required String query}) async {
    final nextPage = state.currentPage + 1;
    state = state.withPage(nextPage);
    await runWithTransitions(_transitions.paging(), () async {
      await SearchFacade.searchRepositories(
        ref: ref,
        query: query,
        page: nextPage,
        strategy: FetchStrategy.more(),
      );
    });
  }
}
```

### SearchFacade - Business Logic

```dart
abstract final class SearchFacade {
  static Future<void> searchRepositories({
    required WidgetRef ref,
    required String query,
    required int page,
    required FetchStrategy strategy,
  }) async {
    final apiClient = ref.read(apiClientProvider);
    final store = ref.read(repositoriesStoreProvider.notifier);

    if (strategy is _InitStrategy) {
      // Clear previous results for new search
      store.clear();
    }

    // Fetch from GitHub API
    final request = RepositorySearchAPIRequest(
      query: query,
      page: page,
      perPage: 30,
    );

    final repositories = await apiClient.sendRequest(request);

    // Cache results in store
    store.add(repositories);
  }
}
```

### API Request

```dart
class RepositorySearchAPIRequest extends ApiRequest<List<Repository>> {
  RepositorySearchAPIRequest({
    required this.query,
    required this.page,
    this.perPage = 30,
  });

  final String query;
  final int page;
  final int perPage;

  @override
  String get path => '/search/repositories';

  @override
  HttpMethod get method => HttpMethod.get;

  @override
  Map<String, String> get headers => {
    'Accept': 'application/vnd.github.v3+json',
  };

  @override
  Map<String, dynamic> get data => {};

  @override
  Map<String, String> get parameters => {
    'q': query,
    'page': '$page',
    'per_page': '$perPage',
    'sort': 'stars',
    'order': 'desc',
  };

  @override
  List<Repository> parse(http.Response response) {
    if (response.statusCode != 200) {
      throw Exception('Failed to search repositories');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    final items = json['items'] as List;

    return items
        .map((item) => Repository.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
```

### Custom Hook - Input Debouncing

```dart
// useDebouncer prevents excessive API calls while typing
void Function() useDebouncer(
  String input,
  Duration delay,
  void Function(String) callback,
) {
  final timeoutRef = useRef<Timer?>(null);

  useEffect(() {
    timeoutRef.value?.cancel();
    timeoutRef.value = Timer(delay, () => callback(input));
    return () => timeoutRef.value?.cancel();
  }, [input, delay, callback]);

  return () => timeoutRef.value?.cancel();
}

// Usage in SearchScreen
final debouncedQuery = useDebouncer(
  query,
  const Duration(seconds: 1),
  (value) => viewModel.search(query: value),
);
```

### UI - SearchScreen

```dart
class SearchScreen extends HookConsumerWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.read(searchViewModelProvider.notifier);
    final searchPhase = ref.watch(searchViewModelProvider);
    final query = useState('');

    // Debounce search input
    useDebouncer(
      query.value,
      const Duration(seconds: 1),
      (value) => viewModel.search(query: value),
    );

    return Scaffold(
      body: Column(
        children: [
          SearchBar(
            value: query.value,
            onChanged: (val) => query.value = val,
          ),
          Expanded(
            child: _buildContent(context, searchPhase, viewModel),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    SearchPhase phase,
    SearchViewModel viewModel,
  ) {
    // Determine UI state based on ViewPhase
    if (phase.isInitializing) {
      return const SearchRepositoriesShimmer();
    }

    if (phase.isFetching && phase.currentQuery.isEmpty) {
      return const SearchRepositoriesShimmer();
    }

    if (phase.hasError) {
      return SearchRepositoriesError(
        onRetry: () => viewModel.search(query: phase.currentQuery),
      );
    }

    if (phase.results.isEmpty) {
      return const SearchRepositoriesEmpty();
    }

    return SearchRepositoriesList(
      onLoadMore: () => viewModel.loadMore(query: phase.currentQuery),
    );
  }
}
```

### Pagination Detection

```dart
// ScrollDetector widget
class ScrollDetector extends StatefulWidget {
  final VoidCallback onReachedBottom;
  final Widget child;

  @override
  State<ScrollDetector> createState() => _ScrollDetectorState();
}

class _ScrollDetectorState extends State<ScrollDetector> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 500) {
      widget.onReachedBottom();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: _scrollController,
      child: widget.child,
    );
  }
}
```

### Data Caching

Results are automatically cached in `RepositoriesStore`:

```dart
final repositoriesStoreProvider =
    NotifierProvider<RepositoriesStore, Map<RepositoryId, Repository>>(
      RepositoriesStore.new,
    );

class RepositoriesStore extends Notifier<Map<RepositoryId, Repository>> {
  @override
  Map<RepositoryId, Repository> build() => {};

  void add(List<Repository> repositories) {
    final newState = <RepositoryId, Repository>{...state};
    for (final repo in repositories) {
      newState[repo.id] = repo;
    }
    state = newState;
  }

  void clear() {
    state = {};
  }
}

// Access individual cached repository
final repositoryProvider = Provider.family<Repository?, RepositoryId>((
  ref,
  repositoryId,
) {
  return ref.watch(repositoriesStoreProvider)[repositoryId];
});
```

---

## Repository Detail Feature

### Overview

Displays comprehensive information about a single repository including metadata (stars, forks, language, license) and allows users to add/remove from favorites.

### Directory Structure

```
lib/features/repo_detail/
├── viewmodel/
│   └── repo_detail_view_model.dart    # State and initialization
├── facade/
│   └── repo_detail_facade.dart        # API coordination
├── view/
│   └── repo_detail_screen.dart        # Main UI screen
├── widgets/
│   ├── repo_avatar.dart               # Owner avatar + link
│   ├── stat_card.dart                 # Star/fork/watcher count
│   ├── detail_item.dart               # Key-value display
│   └── repo_detail_shimmer.dart       # Loading skeleton
├── model/
│   ├── repo_detail.dart               # Complete repo data
│   └── repo_detail_view_phase.dart    # State definition
├── request/
│   └── repo_detail_api_request.dart   # API request
├── store/
│   └── repo_detail_store.dart         # Data cache
└── navigation/
    └── repo_detail_navigator.dart     # Route handling
```

### State Management (RepoDetailViewModel)

#### RepoDetailPhase Definition

```dart
@immutable
final class RepoDetailPhase extends ViewPhaseAdapter<RepoDetailPhase>
    with
        ViewPhaseAdapterInitializing<RepoDetailPhase>,
        ViewPhaseAdapterFetching<RepoDetailPhase> {
  RepoDetailPhase({
    Set<ViewStage> stages = const {ViewStage.initializing},
    this.repositoryId,
  }) : super.from(stages);

  final RepoDetailId? repositoryId;  // Currently viewed repo ID

  RepoDetailPhase copyWith({
    Set<ViewStage>? stages,
    RepoDetailId? repositoryId,
  }) {
    return RepoDetailPhase(
      stages: stages ?? this.stages,
      repositoryId: repositoryId ?? this.repositoryId,
    );
  }
}
```

#### ViewModel Methods

```dart
class RepoDetailViewModel extends Notifier<RepoDetailPhase>
    with ViewModelMixin<RepoDetailPhase> {
  @override
  RepoDetailPhase build() {
    return RepoDetailPhase();
  }

  Future<void> initState(RepoDetailId id) async {
    state = state.copyWith(repositoryId: id);

    await runWithTransitions(_transitions.initializing(), () async {
      await RepoDetailFacade.fetchDetails(
        ref: ref,
        repositoryId: id,
      );
    });
  }
}
```

### RepoDetail Data Model

```dart
class RepoDetail {
  const RepoDetail({
    required this.id,
    required this.name,
    required this.owner,
    required this.description,
    required this.url,
    required this.stars,           // Watchers count
    required this.forks,
    required this.language,         // Primary language
    required this.license,          // License name
    required this.createdAt,
    required this.updatedAt,
    required this.topics,           // Repository topics/tags
  });

  final String id;
  final String name;
  final String owner;
  final String? description;
  final String url;
  final int stars;
  final int forks;
  final String? language;
  final String? license;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<String> topics;

  factory RepoDetail.fromJson(Map<String, dynamic> json) {
    return RepoDetail(
      id: json['id'].toString(),
      name: json['name'] as String,
      owner: json['owner']['login'] as String,
      description: json['description'] as String?,
      url: json['html_url'] as String,
      stars: json['watchers_count'] as int,
      forks: json['forks_count'] as int,
      language: json['language'] as String?,
      license: json['license']?['name'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      topics: List<String>.from(json['topics'] as List? ?? []),
    );
  }
}
```

### RepoDetailFacade - Business Logic

```dart
abstract final class RepoDetailFacade {
  static Future<void> fetchDetails({
    required WidgetRef ref,
    required RepoDetailId repositoryId,
  }) async {
    final apiClient = ref.read(apiClientProvider);
    final store = ref.read(repoDetailStoreProvider.notifier);

    try {
      final request = RepoDetailAPIRequest(repositoryId);
      final detail = await apiClient.sendRequest(request);

      store.set(detail);
    } catch (e) {
      // Error handling - state will show error phase
      rethrow;
    }
  }

  static Future<void> toggleFavorite({
    required WidgetRef ref,
    required RepoDetail detail,
  }) async {
    final favoritesVM = ref.read(favoritesViewModelProvider.notifier);

    final isFavorite = await isFavoritedRepository(ref, detail.id);

    if (isFavorite) {
      await favoritesVM.removeFavorite(
        Repository(
          id: RepositoryId(detail.id),
          name: detail.name,
          fullName: '${detail.owner}/${detail.name}',
          description: detail.description,
          owner: detail.owner,
          url: detail.url,
          stars: detail.stars,
          language: detail.language,
          avatarUrl: '', // Fetched from owner object in real app
        ),
      );
    } else {
      await favoritesVM.addFavorite(detail);
    }
  }
}
```

### API Request

```dart
class RepoDetailAPIRequest extends ApiRequest<RepoDetail> {
  RepoDetailAPIRequest(this.repositoryId) : super();

  final RepoDetailId repositoryId;

  @override
  String get path {
    final [owner, repo] = repositoryId.value.split('/');
    return '/repos/$owner/$repo';
  }

  @override
  HttpMethod get method => HttpMethod.get;

  @override
  Map<String, String> get headers => {
    'Accept': 'application/vnd.github.v3+json',
  };

  @override
  Map<String, dynamic> get data => {};

  @override
  Map<String, String> get parameters => {};

  @override
  RepoDetail parse(http.Response response) {
    if (response.statusCode != 200) {
      throw Exception('Failed to fetch repository details');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return RepoDetail.fromJson(json);
  }
}
```

### In-Memory Store

```dart
final repoDetailStoreProvider =
    NotifierProvider<RepoDetailStore, Map<String, RepoDetail>>(
      RepoDetailStore.new,
    );

class RepoDetailStore extends Notifier<Map<String, RepoDetail>> {
  @override
  Map<String, RepoDetail> build() => {};

  void set(RepoDetail detail) {
    state = {...state, detail.id: detail};
  }

  RepoDetail? get(String id) => state[id];
}
```

### UI - RepoDetailScreen

```dart
class RepoDetailScreen extends HookConsumerWidget {
  const RepoDetailScreen({
    required this.repositoryId,
    Key? key,
  }) : super(key: key);

  final RepoDetailId repositoryId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.read(repoDetailViewModelProvider.notifier);
    final phase = ref.watch(repoDetailViewModelProvider);

    // Fetch details on first build
    useEffect(() {
      viewModel.initState(repositoryId);
      return null;
    }, [repositoryId]);

    return Scaffold(
      appBar: AppBar(
        title: Text(phase.repositoryId?.value ?? 'Repository'),
      ),
      body: _buildContent(context, phase, ref),
    );
  }

  Widget _buildContent(
    BuildContext context,
    RepoDetailPhase phase,
    WidgetRef ref,
  ) {
    if (phase.isInitializing || phase.isFetching) {
      return const RepoDetailShimmer();
    }

    if (phase.hasError) {
      return Center(
        child: Text('Failed to load repository'),
      );
    }

    final detail = ref.watch(
      repoDetailStoreProvider.select(
        (store) => store[phase.repositoryId?.value],
      ),
    );

    if (detail == null) {
      return const SizedBox.shrink();
    }

    return SingleChildScrollView(
      child: Column(
        children: [
          RepoAvatar(
            owner: detail.owner,
            stars: detail.stars,
          ),
          DetailItem(label: 'Description', value: detail.description ?? 'N/A'),
          StatCard(
            stars: detail.stars,
            forks: detail.forks,
          ),
          DetailItem(label: 'Language', value: detail.language ?? 'N/A'),
          DetailItem(label: 'License', value: detail.license ?? 'N/A'),
          FavoriteButton(
            onPressed: () => RepoDetailFacade.toggleFavorite(
              ref: ref,
              detail: detail,
            ),
          ),
        ],
      ),
    );
  }
}
```

---

## Favorites Feature

### Overview

Manages user's favorite repositories with persistent storage using SharedPreferences. Favorites are loaded at app startup and synced across the app.

### Directory Structure

```
lib/features/favorites/
├── viewmodel/
│   └── favorites_view_model.dart      # State and CRUD operations
├── facade/
│   └── favorites_facade.dart          # Persistence logic
├── view/
│   └── favorites_screen.dart          # Main UI screen
├── widgets/
│   ├── favorites_list.dart            # Scrollable list
│   ├── favorites_list_tile.dart       # Individual item
│   └── favorites_empty.dart           # Empty state
├── store/
│   └── favorites_store.dart           # In-memory cache
└── navigation/
    └── favorites_navigator.dart       # Route handling
```

### State Management (FavoritesViewModel)

#### FavoritesPhase Definition

```dart
@immutable
final class FavoritesPhase extends ViewPhaseAdapter<FavoritesPhase> {
  FavoritesPhase({
    Set<ViewStage> stages = const {ViewStage.initializing},
    this.favorites = const [],
  }) : super.from(stages);

  final List<Repository> favorites;

  FavoritesPhase copyWith({
    Set<ViewStage>? stages,
    List<Repository>? favorites,
  }) {
    return FavoritesPhase(
      stages: stages ?? this.stages,
      favorites: favorites ?? this.favorites,
    );
  }
}
```

#### ViewModel Methods

```dart
class FavoritesViewModel extends Notifier<FavoritesPhase>
    with ViewModelMixin<FavoritesPhase> {
  @override
  FavoritesPhase build() {
    return FavoritesPhase();
  }

  Future<void> addFavorite(RepoDetail detail) async {
    final repo = Repository.fromRepoDetail(detail);
    final favorites = {...state.favorites, repo.id: repo};

    state = state.copyWith(favorites: favorites.values.toList());

    await FavoritesFacade.persistFavorites(
      ref: ref,
      favorites: favorites.values.toList(),
    );
  }

  Future<void> removeFavorite(Repository repo) async {
    final favorites = {...state.favorites};
    favorites.remove(repo.id);

    state = state.copyWith(favorites: favorites.values.toList());

    await FavoritesFacade.persistFavorites(
      ref: ref,
      favorites: favorites.values.toList(),
    );
  }

  Future<void> clearAllFavorites() async {
    state = state.copyWith(favorites: []);

    await FavoritesFacade.persistFavorites(
      ref: ref,
      favorites: [],
    );
  }

  Future<void> loadSavedFavorites() async {
    await runWithTransitions(_transitions.initializing(), () async {
      final favorites = await FavoritesFacade.loadFavorites(ref: ref);
      state = state.copyWith(favorites: favorites);
    });
  }
}
```

#### Provider Definition

```dart
final favoritesViewModelProvider =
    NotifierProvider<FavoritesViewModel, FavoritesPhase>(
      FavoritesViewModel.new,
    );
```

### FavoritesFacade - Persistence Logic

```dart
abstract final class FavoritesFacade {
  static const _favoritesKey = 'favorites';

  static Future<void> persistFavorites({
    required WidgetRef ref,
    required List<Repository> favorites,
  }) async {
    final prefs = ref.read(sharedPreferencesProvider);

    // Serialize to JSON
    final json = jsonEncode(
      favorites.map((r) => r.toJson()).toList(),
    );

    // Persist to SharedPreferences
    await prefs.setString(_favoritesKey, json);
  }

  static Future<List<Repository>> loadFavorites({
    required WidgetRef ref,
  }) async {
    final prefs = ref.read(sharedPreferencesProvider);

    // Load from SharedPreferences
    final json = prefs.getString(_favoritesKey);

    if (json == null || json.isEmpty) {
      return [];
    }

    try {
      final list = jsonDecode(json) as List;
      return list
          .map((item) => Repository.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      // Handle corrupted data
      return [];
    }
  }

  static Future<bool> isFavoritedRepository({
    required WidgetRef ref,
    required RepositoryId id,
  }) async {
    final favorites = ref.read(favoritesViewModelProvider).favorites;
    return favorites.any((r) => r.id == id);
  }
}
```

### In-Memory Store

```dart
final favoritesStoreProvider =
    NotifierProvider<FavoritesStore, List<Repository>>(
      FavoritesStore.new,
    );

class FavoritesStore extends Notifier<List<Repository>> {
  @override
  List<Repository> build() => [];

  void setFavorites(List<Repository> repositories) {
    state = repositories;
  }

  void addFavorite(Repository repository) {
    if (!state.any((r) => r.id == repository.id)) {
      state = [...state, repository];
    }
  }

  void removeFavorite(RepositoryId id) {
    state = state.where((r) => r.id != id).toList();
  }
}
```

### UI - FavoritesScreen

```dart
class FavoritesScreen extends HookConsumerWidget {
  const FavoritesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoritesPhase = ref.watch(favoritesViewModelProvider);
    final viewModel = ref.read(favoritesViewModelProvider.notifier);

    useEffect(() {
      // Load favorites on first build
      viewModel.loadSavedFavorites();
      return null;
    }, []);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
      ),
      body: _buildContent(context, favoritesPhase, viewModel),
    );
  }

  Widget _buildContent(
    BuildContext context,
    FavoritesPhase phase,
    FavoritesViewModel viewModel,
  ) {
    if (phase.isInitializing) {
      return const Center(child: CircularProgressIndicator());
    }

    if (phase.favorites.isEmpty) {
      return const FavoritesEmpty();
    }

    return FavoritesList(
      favorites: phase.favorites,
      onRemove: (repo) => viewModel.removeFavorite(repo),
    );
  }
}
```

### SharedPreferences Integration

Favorites are persisted at the app level:

```dart
// In main.dart
Future<AppInitDeps> _loadApp(WidgetRef ref) async {
  final sharedPreferences = await SharedPreferences.getInstance();
  return AppInitDeps(sharedPreferences: sharedPreferences);
}

// Provider override
ProviderScope(
  overrides: [
    sharedPreferencesProvider.overrideWithValue(
      snapshot.requireData.sharedPreferences,
    ),
  ],
  child: MaterialApp(...),
)
```

---

## Navigation Architecture

### Root-Level Navigation

The app uses a bottom navigation bar with nested Navigators for each tab:

```dart
class RootScreen extends HookConsumerWidget {
  const RootScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedTab = useState<TabType>(TabType.search);

    return Scaffold(
      body: _buildBody(selectedTab.value),
      bottomNavigationBar: BottomBar(
        selectedTab: selectedTab.value,
        onTabSelected: (tab) => selectedTab.value = tab,
      ),
    );
  }

  Widget _buildBody(TabType tab) {
    return switch (tab) {
      TabType.search => const SearchNavigator(),
      TabType.favorites => const FavoritesNavigator(),
    };
  }
}
```

### Feature-Level Navigation

Each feature has its own Navigator for deep linking support:

```dart
class SearchNavigator extends StatelessWidget {
  const SearchNavigator({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Navigator(
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(
              builder: (_) => const SearchScreen(),
            );
          case '/detail':
            final id = settings.arguments as RepoDetailId;
            return MaterialPageRoute(
              builder: (_) => RepoDetailScreen(repositoryId: id),
            );
          default:
            return null;
        }
      },
    );
  }
}

class SearchNavigator {
  static void toDetails(BuildContext context, RepoDetailId id) {
    Navigator.of(context).pushNamed('/detail', arguments: id);
  }
}
```

### Deep Linking Flow

```
URL: reeepo.com/repos/flutter/flutter
  ↓
RootScreen receives deep link
  ↓
Routes to SearchNavigator
  ↓
SearchNavigator.toDetails() triggered
  ↓
RepoDetailScreen loads with ID 'flutter/flutter'
```

---

## Summary

### Feature Integration Points

```
RootScreen (Root)
    ├── SearchNavigator
    │   ├── SearchViewModel
    │   │   └── SearchFacade
    │   │       ├── RepositoriesStore
    │   │       └── RepositorySearchAPIRequest
    │   └── SearchScreen
    │       └── SearchRepositoriesList
    │           └── SearchListTile
    │               └── RepoDetailNavigator (deep link)
    │
    ├── FavoritesNavigator
    │   ├── FavoritesViewModel
    │   │   └── FavoritesFacade
    │   │       └── SharedPreferences
    │   └── FavoritesScreen
    │       └── FavoritesList
    │           └── FavoritesListTile (navigation to detail)
    │
    └── (Other features use similar patterns)

RepoDetailScreen (Shared across features)
    ├── RepoDetailViewModel
    │   └── RepoDetailFacade
    │       ├── RepoDetailAPIRequest
    │       ├── RepoDetailStore
    │       └── FavoritesViewModel (toggle favorite)
    └── RepoDetailScreen
        └── FavoriteButton
            └── Updates FavoritesStore
```

### Data Persistence Strategy

- **Session State:** RepositoriesStore, RepoDetailStore, FavoritesStore (in-memory)
- **Long-term Storage:** SharedPreferences (favorites only)
- **Network Data:** Cached in stores to avoid redundant API calls

This modular architecture allows features to evolve independently while sharing core infrastructure and maintaining consistent user experience.
