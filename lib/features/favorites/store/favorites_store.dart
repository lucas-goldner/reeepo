import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:reeepo/core/model/repository.dart';
import 'package:reeepo/features/repo_detail/model/repo_detail.dart';

final favoritesStoreProvider =
    NotifierProvider<FavoritesStore, Map<RepositoryId, RepoDetail>>(
      FavoritesStore.new,
    );

final favoriteProvider = Provider.family<RepoDetail?, RepositoryId>((
  ref,
  repositoryId,
) {
  final favorites = ref.watch(favoritesStoreProvider);
  return favorites[repositoryId];
});

class FavoritesStore extends Notifier<Map<RepositoryId, RepoDetail>> {
  @override
  Map<RepositoryId, RepoDetail> build() {
    return {};
  }

  void set(RepositoryId id, RepoDetail repoDetail) {
    state = {...state, id: repoDetail};
  }

  void add(RepoDetail repoDetail) {
    state = {...state, RepositoryId(repoDetail.id.value): repoDetail};
  }

  void delete(RepositoryId id) {
    state = {...state}..remove(id);
  }

  void clear() {
    state = {};
  }
}
