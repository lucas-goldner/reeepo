import 'package:flutter/foundation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:reeepo/core/model/view_phase.dart';
import 'package:reeepo/core/store/repositories_store.dart';
import 'package:reeepo/features/search/facade/search_facade.dart';
import 'package:reeepo/system/foundation/view_model_mixin.dart';

final searchViewModelProvider =
    NotifierProvider<SearchViewModel, SearchPhase>(
      SearchViewModel.new,
    );

const _transitions = ViewPhaseTransitionFactory<SearchPhase>();

@immutable
final class SearchPhase extends ViewPhaseAdapter<SearchPhase>
    with
        ViewPhaseAdapterInitializing<SearchPhase>,
        ViewPhaseAdapterFetching<SearchPhase> {
  SearchPhase({
    Set<ViewStage> stages = const {ViewStage.initializing},
  }) : super.from(stages);

  @override
  SearchPhase copyWith(Set<ViewStage> stages) {
    return SearchPhase(stages: stages);
  }
}

class SearchViewModel extends Notifier<SearchPhase>
    with ViewModelMixin<SearchPhase> {
  @override
  SearchPhase build() {
    return SearchPhase();
  }

  Future<void> initState() async {
    // Initialize search state if needed
  }

  void dispose() {}

  Future<void> search({required String query}) async {
    await runWithTransitions(_transitions.fetch(), () async {
      ref.read(repositoriesStoreProvider.notifier).clear();
      await SearchFacade.searchRepositories(
        ref: ref,
        query: query,
      );
    });
  }
}
