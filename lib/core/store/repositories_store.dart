import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:reeepo/core/model/repository.dart';

final repositoriesStoreProvider =
    NotifierProvider<RepositoriesStore, Map<RepositoryId, Repository>>(
      RepositoriesStore.new,
    );

final repositoryProvider = Provider.family<Repository?, RepositoryId>((
  ref,
  repositoryId,
) {
  final repositories = ref.watch(repositoriesStoreProvider);
  return repositories[repositoryId];
});

class RepositoriesStore extends Notifier<Map<RepositoryId, Repository>> {
  @override
  Map<RepositoryId, Repository> build() {
    return {};
  }

  void set(Repository repository) {
    state = {...state, repository.id: repository};
  }

  void add(List<Repository> repositories) {
    final newState = <RepositoryId, Repository>{...state};
    for (final repository in repositories) {
      newState[repository.id] = repository;
    }
    state = newState;
  }

  void clear() {
    state = {};
  }
}
