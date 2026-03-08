import 'package:flutter/material.dart';
import 'package:reeepo/core/extensions/ctx_ex.dart';
import 'package:reeepo/core/widgets/dimensions.dart';
import 'package:reeepo/core/widgets/gradient_box.dart';
import 'package:reeepo/features/search/widgets/search_bar.dart';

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
            floating: true,
            snap: true,
            expandedHeight: 60,
            collapsedHeight: 60,
            backgroundColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: EdgeInsets.symmetric(horizontal: Sizes.size16),
              title: Searchbar(hintText: context.l10n.searchHint),
              centerTitle: false,
            ),
          ),
          SliverFillRemaining(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.search,
                    size: Sizes.size64,
                    color: Colors.grey[400],
                  ),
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
