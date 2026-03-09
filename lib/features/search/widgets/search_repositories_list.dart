import 'package:flutter/material.dart';
import 'package:reeepo/core/constants.dart';
import 'package:reeepo/core/model/repository.dart';
import 'package:reeepo/features/search/widgets/search_list_tile.dart';

class SearchRepositoriesList extends StatelessWidget {
  const SearchRepositoriesList({
    required this.repositories,
    this.onRepositoryTap,
    super.key,
  });

  final List<Repository> repositories;
  final void Function(Repository)? onRepositoryTap;

  @override
  Widget build(BuildContext context) {
    return SliverList(
      key: const Key(WidgetKeys.searchList),
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final repository = repositories[index];
          return SearchListTile(
            key: ValueKey(repository.id),
            repository: repository,
            onTap: () => onRepositoryTap?.call(repository),
          );
        },
        childCount: repositories.length,
        findChildIndexCallback: (key) {
          if (key is ValueKey<dynamic>) {
            final targetId = key.value;
            return repositories.indexWhere((repo) => repo.id == targetId);
          }
          return null;
        },
      ),
    );
  }
}
