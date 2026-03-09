import 'package:flutter/foundation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:reeepo/core/model/view_phase.dart';
import 'package:reeepo/features/search/facade/fetch_strategy.dart';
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
        ViewPhaseAdapterFetching<SearchPhase>,
        ViewPhaseAdapterPaging<SearchPhase> {
  SearchPhase({
    Set<ViewStage> stages = const {ViewStage.initializing},
    this.currentPage = 1,
    this.currentQuery = '',
  }) : super.from(stages);

  final int currentPage;
  final String currentQuery;

  @override
  SearchPhase copyWith(Set<ViewStage> stages) {
    return SearchPhase(
      stages: stages,
      currentPage: currentPage,
      currentQuery: currentQuery,
    );
  }

  SearchPhase withPage(int page) {
    return SearchPhase(
      stages: stages,
      currentPage: page,
      currentQuery: currentQuery,
    );
  }

  SearchPhase withQuery(String query) {
    return SearchPhase(
      stages: stages,
      currentPage: currentPage,
      currentQuery: query,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SearchPhase &&
        super == other &&
        other.currentPage == currentPage &&
        other.currentQuery == currentQuery;
  }

  @override
  int get hashCode =>
      super.hashCode ^ currentPage.hashCode ^ currentQuery.hashCode;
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
    state = state.withQuery(query).withPage(1);
    await runWithTransitions(_transitions.fetch(), () async {
      await SearchFacade.searchRepositories(
        ref: ref,
        query: query,
        page: 1,
        strategy: FetchStrategy.init(),
      );
    });
  }

  Future<void> loadMore({required String query}) async {
    final nextPage = state.currentPage + 1;
    state = state.withPage(nextPage);
    await runWithTransitions(_transitions.paging(), () async {
      await SearchFacade.searchRepositories(
        ref: ref,
        query: query,
        page: nextPage,
        strategy: FetchStrategy.more(),
      );
    });
  }
}
