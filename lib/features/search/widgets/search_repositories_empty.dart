import 'package:flutter/material.dart';
import 'package:reeepo/core/constants.dart';
import 'package:reeepo/core/extensions/ctx_ex.dart';
import 'package:reeepo/core/widgets/dimensions.dart';

class SearchRepositoriesEmpty extends StatelessWidget {
  const SearchRepositoriesEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      key: const Key(WidgetKeys.emptyScreen),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search, size: Sizes.size64, color: Colors.grey[400]),
          Spacings.vBox16,
          Text(
            context.l10n.searchRepositories,
            style: context.textTheme.headlineSmall,
          ),
        ],
      ),
    );
  }
}
