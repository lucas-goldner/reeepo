import 'package:flutter/material.dart';
import 'package:reeepo/core/extensions/ctx_ex.dart';
import 'package:reeepo/core/widgets/dimensions.dart';

class FavoritesEmpty extends StatelessWidget {
  const FavoritesEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.star, size: Sizes.size64, color: Colors.grey[400]),
          Spacings.vBox16,
          Text(
            context.l10n.noFavoritesYet,
            style: context.textTheme.headlineSmall,
          ),
        ],
      ),
    );
  }
}
