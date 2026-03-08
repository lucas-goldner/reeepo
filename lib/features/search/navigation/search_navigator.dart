import 'package:flutter/material.dart';

import 'package:reeepo/features/repo_detail/view/repo_detail_screen.dart';
import 'package:reeepo/features/search/view/search_screen.dart';

class SearchNavigator extends StatelessWidget {
  const SearchNavigator({required this.scrollController, super.key});

  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    return Navigator(
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case RepoDetailScreen.routeName:
            final repoId = settings.arguments as String? ?? '1296269';
            return MaterialPageRoute(
              builder: (context) => RepoDetailScreen(
                repoDetailId: repoId,
              ),
            );
          default:
            return MaterialPageRoute(
              builder: (context) =>
                  SearchScreen(scrollController: scrollController),
            );
        }
      },
    );
  }
}
