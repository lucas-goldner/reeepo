import 'package:flutter/material.dart';
import 'package:reeepo/core/widgets/dimensions.dart';
import 'package:reeepo/core/widgets/gradient_box.dart';

class SearchScreen extends StatelessWidget {
  final ScrollController scrollController;

  const SearchScreen({required this.scrollController, super.key});

  @override
  Widget build(BuildContext context) {
    return GradientBox(
      child: CustomScrollView(
        controller: scrollController,
        slivers: [
          SliverAppBar(
            title: const Text('Search'),
            floating: true,
            snap: true,
            backgroundColor: Colors.transparent,
          ),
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
