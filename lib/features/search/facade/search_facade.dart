import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:reeepo/core/application/api_client_provider.dart';
import 'package:reeepo/core/store/repositories_store.dart';
import 'package:reeepo/features/search/request/repository_search_api_request.dart';

class SearchFacade {
  static Future<void> searchRepositories({
    required Ref ref,
    required String query,
  }) async {
    final apiClient = ref.read(apiClientProvider);
    final request = RepositorySearchAPIRequest(query: query);
    final repositories = await apiClient.sendRequest(request);

    ref.read(repositoriesStoreProvider.notifier).add(repositories);
  }
}
