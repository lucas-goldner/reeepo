import 'package:flutter/material.dart';
import 'package:reeepo/features/search/widgets/search_list_tile.dart';

class SearchRepositoriesShimmer extends StatelessWidget {
  const SearchRepositoriesShimmer({this.itemCount = 10, super.key});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        return SearchListTile.shimmer();
      }, childCount: itemCount),
    );
  }
}
