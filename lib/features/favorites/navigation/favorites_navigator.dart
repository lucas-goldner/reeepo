import 'package:flutter/material.dart';
import 'package:reeepo/features/favorites/screens/favorites_screen.dart';

class FavoritesNavigator extends StatelessWidget {
  final ScrollController scrollController;

  const FavoritesNavigator({required this.scrollController, super.key});

  static void popToRoot() {
    // Placeholder for pop to root functionality
  }

  @override
  Widget build(BuildContext context) {
    return Navigator(
      onGenerateRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) =>
              FavoritesScreen(scrollController: scrollController),
        );
      },
    );
  }
}
