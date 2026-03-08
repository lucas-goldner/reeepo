import 'package:flutter/material.dart';
import 'package:reeepo/features/search/screens/search_screen.dart';

class SearchNavigator extends StatelessWidget {
  const SearchNavigator({required this.scrollController, super.key});

  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    return Navigator(
      onGenerateRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) =>
              SearchScreen(scrollController: scrollController),
        );
      },
    );
  }
}
