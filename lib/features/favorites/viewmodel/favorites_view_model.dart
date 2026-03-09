import 'package:flutter/foundation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:reeepo/core/model/repository.dart';
import 'package:reeepo/core/model/view_phase.dart';
import 'package:reeepo/features/favorites/facade/favorites_facade.dart';
import 'package:reeepo/features/repo_detail/model/repo_detail.dart';
import 'package:reeepo/system/foundation/view_model_mixin.dart';

final favoritesViewModelProvider =
    NotifierProvider<FavoritesViewModel, FavoritesPhase>(
      FavoritesViewModel.new,
    );

const _transitions = ViewPhaseTransitionFactory<FavoritesPhase>();

@immutable
final class FavoritesPhase extends ViewPhaseAdapter<FavoritesPhase>
    with
        ViewPhaseAdapterInitializing<FavoritesPhase>,
        ViewPhaseAdapterSubmitting<FavoritesPhase> {
  FavoritesPhase({Set<ViewStage> stages = const {ViewStage.initializing}})
    : super.from(stages);

  @override
  FavoritesPhase copyWith(Set<ViewStage> stages) {
    return FavoritesPhase(stages: stages);
  }
}

class FavoritesViewModel extends Notifier<FavoritesPhase>
    with ViewModelMixin<FavoritesPhase> {
  @override
  FavoritesPhase build() {
    return FavoritesPhase();
  }

  Future<void> initState() async {}

  Future<void> addFavorite(RepoDetail repoDetail) async {
    await runWithTransitions(_transitions.submit(), () async {
      await FavoritesFacade.add(ref: ref, repoDetail: repoDetail);
    });
  }

  Future<void> removeFavorite(RepositoryId repositoryId) async {
    await runWithTransitions(_transitions.submit(), () async {
      await FavoritesFacade.delete(ref: ref, repositoryId: repositoryId);
    });
  }
}
