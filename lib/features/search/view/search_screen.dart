import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:reeepo/core/extensions/ctx_ex.dart';
import 'package:reeepo/core/store/repositories_store.dart';
import 'package:reeepo/core/widgets/dimensions.dart';
import 'package:reeepo/core/widgets/gradient_box.dart';
import 'package:reeepo/features/repo_detail/view/repo_detail_screen.dart';
import 'package:reeepo/features/search/hooks/use_debouncer.dart';
import 'package:reeepo/features/search/viewmodel/search_view_model.dart';
import 'package:reeepo/features/search/widgets/search_bar.dart';
import 'package:reeepo/features/search/widgets/search_repositories_empty.dart';
import 'package:reeepo/features/search/widgets/search_repositories_list.dart';
import 'package:reeepo/features/search/widgets/search_repositories_shimmer.dart';

class SearchScreen extends HookConsumerWidget {
  const SearchScreen({required this.scrollController, super.key});

  final ScrollController scrollController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchPhase = ref.watch(searchViewModelProvider);
    final searchViewmodel = ref.read(searchViewModelProvider.notifier);

    final repositories = ref.watch(repositoriesStoreProvider).values.toList();

    final debouncer = useDebouncer<String>(
      duration: const Duration(milliseconds: 500),
      callback: (query) {
        if (query.isNotEmpty) {
          searchViewmodel.search(query: query);
        }
      },
    );

    return GradientBox(
      child: CustomScrollView(
        controller: scrollController,
        slivers: [
          SliverAppBar(
            floating: true,
            snap: true,
            expandedHeight: 60,
            collapsedHeight: 60,
            backgroundColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.symmetric(
                horizontal: Sizes.size16,
              ),
              title: Searchbar(
                hintText: context.l10n.searchHint,
                onChanged: debouncer.call,
              ),
              centerTitle: false,
            ),
          ),

          switch ((searchPhase.isFetching, repositories.isEmpty)) {
            (true, _) => const SearchRepositoriesShimmer(),
            (_, true) => const SliverFillRemaining(
              child: SearchRepositoriesEmpty(),
            ),
            (_, false) => SearchRepositoriesList(
              repositories: repositories,
              onRepositoryTap: (repo) {
                Navigator.of(context).pushNamed(
                  RepoDetailScreen.routeName,
                  arguments: repo.id.value,
                );
              },
            ),
          },
        ],
      ),
    );
  }
}
