import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:reeepo/core/model/repository.dart';
import 'package:reeepo/features/favorites/store/favorites_store.dart';
import 'package:reeepo/features/repo_detail/model/repo_detail.dart';

final repoDetailStoreProvider =
    NotifierProvider<RepoDetailStore, Map<RepoDetailId, RepoDetail>>(
      RepoDetailStore.new,
    );

final repoDetailProvider = Provider.family<RepoDetail?, RepoDetailId>((
  ref,
  repoDetailId,
) {
  final repoDetail = ref.watch(repoDetailStoreProvider)[repoDetailId];

  if (repoDetail != null) {
    return repoDetail;
  }

  // Fall back to favoritesProvider if not found in repos
  final favorites = ref.watch(favoritesStoreProvider);
  return favorites[RepositoryId(repoDetailId.value)];
});

class RepoDetailStore extends Notifier<Map<RepoDetailId, RepoDetail>> {
  @override
  Map<RepoDetailId, RepoDetail> build() {
    return {};
  }

  void set(RepoDetail repoDetail) {
    state = {...state, repoDetail.id: repoDetail};
  }

  void add(List<RepoDetail> repoDetails) {
    final newState = <RepoDetailId, RepoDetail>{...state};
    for (final repoDetail in repoDetails) {
      newState[repoDetail.id] = repoDetail;
    }
    state = newState;
  }

  void clear() {
    state = {};
  }
}
