import 'package:flutter/material.dart';
import 'package:reeepo/features/search/screens/search_screen.dart';

class SearchNavigator extends StatelessWidget {
  final ScrollController scrollController;

  const SearchNavigator({required this.scrollController, super.key});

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
