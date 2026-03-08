import 'package:flutter/material.dart';
import 'package:reeepo/core/widgets/dimensions.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({required this.scrollController, super.key});

  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        controller: scrollController,
        slivers: [
          const SliverAppBar(
            title: Text('Favorites'),
            floating: true,
            snap: true,
          ),
          SliverFillRemaining(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite,
                    size: Sizes.size64,
                    color: Colors.grey[400],
                  ),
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
