import 'package:flutter/material.dart';
import 'package:reeepo/core/extensions/ctx_ex.dart';
import 'package:reeepo/core/widgets/dimensions.dart';
import 'package:reeepo/features/repo_detail/model/repo_detail.dart';

sealed class FavoritesListTile extends StatelessWidget {

  factory FavoritesListTile({
    required RepoDetail repoDetail,
    VoidCallback? onTap,
    VoidCallback? onFavoriteTap,
  }) {
    return _FavoritesListTileDefault(
      repoDetail: repoDetail,
      onTap: onTap,
      onFavoriteTap: onFavoriteTap,
    );
  }
  const FavoritesListTile._({required super.key});
}

class _FavoritesListTileDefault extends FavoritesListTile {
  const _FavoritesListTileDefault({
    required this.repoDetail,
    this.onTap,
    this.onFavoriteTap,
  }) : super._(key: null);

  final RepoDetail repoDetail;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: Sizes.size16,
        vertical: Sizes.size8,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(Sizes.size16),
          child: Container(
            decoration: BoxDecoration(
              color: context.colorScheme.surface,
              borderRadius: BorderRadius.circular(Sizes.size16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  offset: const Offset(Sizes.size0, Sizes.size2),
                  blurRadius: Sizes.size8,
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(Sizes.size12),
              child: Row(
                children: [
                  // Image with rounded border
                  Container(
                    width: Sizes.size56,
                    height: Sizes.size56,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(Sizes.size12),
                      color: context.colorScheme.surfaceContainerHighest,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(Sizes.size12),
                      child: repoDetail.ownerAvatarUrl != null
                          ? Image.network(
                              repoDetail.ownerAvatarUrl!,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(
                                  Icons.folder,
                                  color: context.colorScheme.secondary,
                                );
                              },
                            )
                          : Icon(
                              Icons.folder,
                              color: context.colorScheme.secondary,
                            ),
                    ),
                  ),
                  Spacings.hBox12,
                  // Title and Description
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          repoDetail.fullName ?? 'Unknown',
                          style: context.textTheme.titleMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (repoDetail.description != null &&
                            repoDetail.description!.isNotEmpty) ...[
                          Spacings.vBox4,
                          Text(
                            repoDetail.description!,
                            style: context.textTheme.bodySmall.copyWith(
                              color: context.colorScheme.secondary,
                            ),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ],
                    ),
                  ),
                  Spacings.hBox12,
                  // Favorite star icon
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: onFavoriteTap,
                      borderRadius: BorderRadius.circular(Sizes.size20),
                      child: Padding(
                        padding: const EdgeInsets.all(Sizes.size8),
                        child: Icon(
                          Icons.star,
                          color: context.colorScheme.primary,
                          size: Sizes.size24,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
