import 'package:flutter/material.dart';
import 'package:reeepo/core/extensions/ctx_ex.dart';
import 'package:reeepo/core/model/repository.dart';
import 'package:reeepo/core/widgets/dimensions.dart';
import 'package:reeepo/core/widgets/gradient_box.dart';
import 'package:reeepo/features/search/widgets/search_bar.dart';
import 'package:reeepo/features/search/widgets/search_repositories_empty.dart';
import 'package:reeepo/features/search/widgets/search_repositories_list.dart';
import 'package:reeepo/features/search/widgets/search_repositories_shimmer.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({required this.scrollController, super.key});

  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    // TODO(lucas-goldner): Mock data for testing
    const isLoading = false;
    final repositories = [
      Repository(
        id: RepositoryId('1'),
        name: 'Name',
        description: 'Description',
        thumbnailUrl: 'ThumbnailUrl',
      ),
      Repository(
        id: RepositoryId('2'),
        name: 'Name',
        description: 'Description',
        thumbnailUrl: 'ThumbnailUrl',
      ),
      Repository(
        id: RepositoryId('3'),
        name: 'Name',
        description: 'Description',
        thumbnailUrl: 'ThumbnailUrl',
      ),
      Repository(
        id: RepositoryId('4'),
        name: 'Name',
        description: 'Description',
        thumbnailUrl: 'ThumbnailUrl',
      ),
      Repository(
        id: RepositoryId('5'),
        name: 'Name',
        description: 'Description',
        thumbnailUrl: 'ThumbnailUrl',
      ),
      Repository(
        id: RepositoryId('6'),
        name: 'Name',
        description: 'Description',
        thumbnailUrl: 'ThumbnailUrl',
      ),
      Repository(
        id: RepositoryId('7'),
        name: 'Name',
        description: 'Description',
        thumbnailUrl: 'ThumbnailUrl',
      ),
      Repository(
        id: RepositoryId('8'),
        name: 'Name',
        description: 'Description',
        thumbnailUrl: 'ThumbnailUrl',
      ),
      Repository(
        id: RepositoryId('9'),
        name: 'Name',
        description: 'Description',
        thumbnailUrl: 'ThumbnailUrl',
      ),
      Repository(
        id: RepositoryId('10'),
        name: 'Name',
        description: 'Description',
        thumbnailUrl: 'ThumbnailUrl',
      ),
      Repository(
        id: RepositoryId('11'),
        name: 'Name',
        description: 'Description',
        thumbnailUrl: 'ThumbnailUrl',
      ),
      Repository(
        id: RepositoryId('12'),
        name: 'Name',
        description: 'Description',
        thumbnailUrl: 'ThumbnailUrl',
      ),
      Repository(
        id: RepositoryId('13'),
        name: 'Name',
        description: 'Description',
        thumbnailUrl: 'ThumbnailUrl',
      ),
      Repository(
        id: RepositoryId('14'),
        name: 'Name',
        description: 'Description',
        thumbnailUrl: 'ThumbnailUrl',
      ),
      Repository(
        id: RepositoryId('15'),
        name: 'Name',
        description: 'Description',
        thumbnailUrl: 'ThumbnailUrl',
      ),
      Repository(
        id: RepositoryId('16'),
        name: 'Name',
        description: 'Description',
        thumbnailUrl: 'ThumbnailUrl',
      ),
      Repository(
        id: RepositoryId('17'),
        name: 'Name',
        description: 'Description',
        thumbnailUrl: 'ThumbnailUrl',
      ),
      Repository(
        id: RepositoryId('18'),
        name: 'Name',
        description: 'Description',
        thumbnailUrl: 'ThumbnailUrl',
      ),
    ];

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
              titlePadding:
                  const EdgeInsets.symmetric(horizontal: Sizes.size16),
              title: Searchbar(hintText: context.l10n.searchHint),
              centerTitle: false,
            ),
          ),

          switch ((isLoading, repositories.isEmpty)) {
            (true, _) => const SearchRepositoriesShimmer(),
            (_, true) => const SliverFillRemaining(
              child: SearchRepositoriesEmpty(),
            ),
            (_, false) =>
              SearchRepositoriesList(repositories: repositories),
          },
        ],
      ),
    );
  }
}
