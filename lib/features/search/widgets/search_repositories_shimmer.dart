import 'package:flutter/material.dart';
import 'package:reeepo/features/search/widgets/search_list_tile.dart';

class SearchRepositoriesShimmer extends StatelessWidget {
  final int itemCount;

  const SearchRepositoriesShimmer({this.itemCount = 10, super.key});

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        return SearchListTile.shimmer();
      }, childCount: itemCount),
    );
  }
}
