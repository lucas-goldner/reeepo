import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:reeepo/core/application/api_client_provider.dart';
import 'package:reeepo/features/repo_detail/request/repo_detail_api_request.dart';
import 'package:reeepo/features/repo_detail/store/repo_detail_store.dart';

class RepoDetailFacade {
  static Future<void> fetchRepoDetail({
    required Ref ref,
    required String owner,
    required String repo,
  }) async {
    final apiClient = ref.read(apiClientProvider);
    final request = RepoDetailAPIRequest(owner: owner, repo: repo);
    final repoDetail = await apiClient.sendRequest(request);

    ref.read(repoDetailStoreProvider.notifier).set(repoDetail);
  }
}
