import 'package:flutter/material.dart';
import 'package:reeepo/features/favorites/view/favorites_screen.dart';
import 'package:reeepo/features/repo_detail/view/repo_detail_screen.dart';

class FavoritesNavigator extends StatelessWidget {
  const FavoritesNavigator({required this.scrollController, super.key});

  final ScrollController scrollController;

  static final GlobalKey<NavigatorState> _navigatorKey =
      GlobalKey<NavigatorState>();

  static void popToRoot() {
    _navigatorKey.currentState?.popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: _navigatorKey,
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case RepoDetailScreen.routeName:
            final repoDetailId = settings.arguments as String?;
            if (repoDetailId != null) {
              return MaterialPageRoute(
                builder: (context) => RepoDetailScreen(
                  repoDetailId: repoDetailId,
                  onFavoriteDelete: popToRoot,
                ),
              );
            }
            return MaterialPageRoute(
              builder: (context) =>
                  FavoritesScreen(scrollController: scrollController),
            );
          case '/':
          default:
            return MaterialPageRoute(
              builder: (context) =>
                  FavoritesScreen(scrollController: scrollController),
            );
        }
      },
    );
  }
}
