import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:reeepo/core/extensions/ctx_ex.dart';
import 'package:reeepo/core/model/repository.dart';
import 'package:reeepo/core/widgets/gradient_box.dart';
import 'package:reeepo/features/favorites/store/favorites_store.dart';
import 'package:reeepo/features/favorites/viewmodel/favorites_view_model.dart';
import 'package:reeepo/features/favorites/widgets/favorites_empty.dart';
import 'package:reeepo/features/favorites/widgets/favorites_list.dart';
import 'package:reeepo/features/repo_detail/view/repo_detail_screen.dart';

class FavoritesScreen extends HookConsumerWidget {
  const FavoritesScreen({required this.scrollController, super.key});

  final ScrollController scrollController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesStoreProvider).values.toList();

    useEffect(() {
      scheduleMicrotask(() {
        ref.read(favoritesViewModelProvider.notifier).initState();
      });
      return null;
    }, []);

    return GradientBox(
      child: CustomScrollView(
        controller: scrollController,
        slivers: [
          SliverAppBar(
            title: Text(context.l10n.favorites),
            floating: true,
            snap: true,
            backgroundColor: Colors.transparent,
          ),
          switch (favorites.isEmpty) {
            true => const SliverFillRemaining(child: FavoritesEmpty()),
            false => FavoritesList(
              favorites: favorites,
              onRepositoryTap: (repoDetail) {
                Navigator.of(context).pushNamed(
                  RepoDetailScreen.routeName,
                  arguments: repoDetail.id.value,
                );
              },
              onFavoriteTap: (repoDetail) {
                ref
                    .read(favoritesViewModelProvider.notifier)
                    .removeFavorite(RepositoryId(repoDetail.id.value));
              },
            ),
          },
        ],
      ),
    );
  }
}
