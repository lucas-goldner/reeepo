import 'package:flutter/material.dart';
import 'package:reeepo/core/constants.dart';
import 'package:reeepo/features/favorites/widgets/favorites_list_tile.dart';
import 'package:reeepo/features/repo_detail/model/repo_detail.dart';

class FavoritesList extends StatelessWidget {
  const FavoritesList({
    required this.favorites,
    this.onRepositoryTap,
    this.onFavoriteTap,
    super.key,
  });

  final List<RepoDetail> favorites;
  final void Function(RepoDetail)? onRepositoryTap;
  final void Function(RepoDetail)? onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    return SliverList(
      key: const Key(WidgetKeys.favoritesList),
      delegate: SliverChildBuilderDelegate((context, index) {
        final favorite = favorites[index];
        return FavoritesListTile(
          repoDetail: favorite,
          onTap: () => onRepositoryTap?.call(favorite),
          onFavoriteTap: () => onFavoriteTap?.call(favorite),
        );
      }, childCount: favorites.length),
    );
  }
}
