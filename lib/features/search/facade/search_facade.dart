import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:reeepo/core/application/api_client_provider.dart';
import 'package:reeepo/core/store/repositories_store.dart';
import 'package:reeepo/features/search/facade/fetch_strategy.dart';
import 'package:reeepo/features/search/request/repository_search_api_request.dart';

class SearchFacade {
  static Future<void> searchRepositories({
    required Ref ref,
    required String query,
    required int page,
    required FetchStrategy strategy,
  }) async {
    final apiClient = ref.read(apiClientProvider);

    switch (strategy) {
      case FetchStrategyInit():
        ref.read(repositoriesStoreProvider.notifier).clear();
      case FetchStrategyMore():
        // Keep appending when loading more
    }

    final request = RepositorySearchAPIRequest(
      query: query,
      page: page,
    );
    final repositories = await apiClient.sendRequest(request);

    ref.read(repositoriesStoreProvider.notifier).add(repositories);
  }
}
