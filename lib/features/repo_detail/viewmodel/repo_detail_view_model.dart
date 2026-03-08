import 'package:flutter/foundation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:reeepo/core/model/repository.dart';

import 'package:reeepo/core/model/view_phase.dart';
import 'package:reeepo/features/repo_detail/facade/repo_detail_facade.dart';
import 'package:reeepo/system/foundation/view_model_mixin.dart';

final repoDetailViewModelProvider =
    NotifierProvider<RepoDetailViewModel, RepoDetailPhase>(
      RepoDetailViewModel.new,
    );

const _transitions = ViewPhaseTransitionFactory<RepoDetailPhase>();

@immutable
final class RepoDetailPhase extends ViewPhaseAdapter<RepoDetailPhase>
    with
        ViewPhaseAdapterInitializing<RepoDetailPhase>,
        ViewPhaseAdapterFetching<RepoDetailPhase> {
  RepoDetailPhase({Set<ViewStage> stages = const {ViewStage.initializing}})
    : super.from(stages);

  @override
  RepoDetailPhase copyWith(Set<ViewStage> stages) {
    return RepoDetailPhase(stages: stages);
  }
}

class RepoDetailViewModel extends Notifier<RepoDetailPhase>
    with ViewModelMixin<RepoDetailPhase> {
  @override
  RepoDetailPhase build() {
    return RepoDetailPhase();
  }

  void initState({Repository? repo}) {
    if (repo != null && repo.owner != null) {
      runWithTransitions(_transitions.fetch(), () async {
        await RepoDetailFacade.fetchRepoDetail(
          ref: ref,
          owner: repo.owner!,
          repo: repo.name,
        );
      });
    }
  }
}
