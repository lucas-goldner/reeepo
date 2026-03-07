import 'package:flutter/material.dart';
import 'package:reeepo/core/widgets/dimensions.dart';

class FavoritesScreen extends StatelessWidget {
  final ScrollController scrollController;

  const FavoritesScreen({required this.scrollController, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        controller: scrollController,
        slivers: [
          SliverAppBar(
            title: const Text('Favorites'),
            floating: true,
            snap: true,
          ),
          SliverFillRemaining(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite, size: Sizes.size64, color: Colors.grey[400]),
                  Spacings.vBox16,
                  Text(
                    'No favorites yet',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
