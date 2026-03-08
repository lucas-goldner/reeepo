import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:reeepo/features/repo_detail/model/repo_detail.dart';

final repoDetailStoreProvider =
    NotifierProvider<RepoDetailStore, Map<RepoDetailId, RepoDetail>>(
      RepoDetailStore.new,
    );

final repoDetailProvider = Provider.family<RepoDetail?, RepoDetailId>((
  ref,
  repoDetailId,
) {
  final repoDetails = ref.watch(repoDetailStoreProvider);
  return repoDetails[repoDetailId];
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
