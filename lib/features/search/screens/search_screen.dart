import 'package:flutter/material.dart';
import 'package:reeepo/core/widgets/dimensions.dart';

class SearchScreen extends StatelessWidget {
  final ScrollController scrollController;

  const SearchScreen({required this.scrollController, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        controller: scrollController,
        slivers: [
          SliverAppBar(title: const Text('Search'), floating: true, snap: true),
          SliverFillRemaining(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.search, size: Sizes.size64, color: Colors.grey[400]),
                  Spacings.vBox16,
                  Text(
                    'Search repositories',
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
