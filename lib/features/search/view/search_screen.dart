import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:reeepo/core/constants.dart';
import 'package:reeepo/core/extensions/ctx_ex.dart';
import 'package:reeepo/core/store/repositories_store.dart';
import 'package:reeepo/core/widgets/dimensions.dart';
import 'package:reeepo/core/widgets/gradient_box.dart';
import 'package:reeepo/features/repo_detail/view/repo_detail_screen.dart';
import 'package:reeepo/features/search/hooks/use_debouncer.dart';
import 'package:reeepo/features/search/viewmodel/search_view_model.dart';
import 'package:reeepo/features/search/widgets/scroll_detector.dart';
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

    // Create persistent text controller for searchbar
    final searchbarController = useTextEditingController();

    final bottomPadding = MediaQuery.paddingOf(context).bottom;

    final debouncer = useDebouncer<String>(
      duration: const Duration(seconds: 1),
      callback: (query) {
        if (query.isNotEmpty) {
          searchViewmodel.search(query: query);
        }
      },
    );

    return GradientBox(
      child: ScrollDetector(
        scrollController: scrollController,
        onBottomReached: () {
          if (!searchPhase.isPaging && searchbarController.text.isNotEmpty) {
            searchViewmodel.loadMore(query: searchbarController.text);
          }
        },
        child: CustomScrollView(
          controller: scrollController,
          slivers: [
            SliverAppBar(
              floating: true,
              toolbarHeight: 60,
              backgroundColor: context.colorScheme.primary,
              title: Padding(
                padding: const EdgeInsets.symmetric(horizontal: Sizes.size16),
                child: Searchbar(
                  hintText: context.l10n.searchHint,
                  onChanged: debouncer.call,
                  onSubmitted: (query) {
                    if (query.isNotEmpty) {
                      searchViewmodel.search(query: query);
                    }
                  },
                  controller: searchbarController,
                ),
              ),
            ),

            if (repositories.isEmpty && searchPhase.isFetching)
              const SearchRepositoriesShimmer()
            else if (repositories.isEmpty && searchbarController.text.isEmpty)
              SliverFillRemaining(
                child: Center(
                  key: const Key(WidgetKeys.homeScreen),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.search,
                        size: Sizes.size64,
                        color: Colors.grey[400],
                      ),
                      Spacings.vBox16,
                      Text(
                        context.l10n.searchRepositories,
                        style: context.textTheme.headlineSmall,
                      ),
                    ],
                  ),
                ),
              )
            else if (repositories.isEmpty)
              const SliverFillRemaining(child: SearchRepositoriesEmpty())
            else
              SearchRepositoriesList(
                repositories: repositories,
                onRepositoryTap: (repo) {
                  Navigator.of(context).pushNamed(
                    RepoDetailScreen.routeName,
                    arguments: repo.id.value,
                  );
                },
              ),

            if (searchPhase.isPaging) const SearchRepositoriesShimmer(),
            SliverToBoxAdapter(child: SizedBox(height: bottomPadding)),
          ],
        ),
      ),
    );
  }
}
