import 'package:flutter/material.dart';
import 'package:reeepo/core/model/repository.dart';
import 'package:reeepo/features/search/widgets/search_list_tile.dart';

class SearchRepositoriesList extends StatelessWidget {
  final List<Repository> repositories;
  final void Function(Repository)? onRepositoryTap;

  const SearchRepositoriesList({
    required this.repositories,
    this.onRepositoryTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        final repository = repositories[index];
        return SearchListTile(
          repository: repository,
          onTap: () => onRepositoryTap?.call(repository),
        );
      }, childCount: repositories.length),
    );
  }
}
