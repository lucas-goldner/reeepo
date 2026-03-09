import 'package:flutter/material.dart';
import 'package:reeepo/core/extensions/ctx_ex.dart';
import 'package:reeepo/core/model/repository.dart';
import 'package:reeepo/core/widgets/dimensions.dart';
import 'package:reeepo/core/widgets/shimmer_box.dart';

sealed class SearchListTile extends StatelessWidget {

  factory SearchListTile({
    required Repository repository,
    VoidCallback? onTap,
    Key? key,
  }) {
    return _SearchListTileDefault(repository: repository, onTap: onTap, key: key);
  }
  const SearchListTile._({required super.key});

  factory SearchListTile.shimmer() {
    return const _SearchListTileShimmer();
  }
}

class _SearchListTileDefault extends SearchListTile {
  const _SearchListTileDefault({
    required this.repository,
    this.onTap,
    super.key,
  }) : super._();

  final Repository repository;
  final VoidCallback? onTap;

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
                      child: repository.thumbnailUrl != null
                          ? Image.network(
                              repository.thumbnailUrl!,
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
                          repository.name,
                          style: context.textTheme.titleMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (repository.description != null &&
                            repository.description!.isNotEmpty) ...[
                          Spacings.vBox4,
                          Text(
                            repository.description!,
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SearchListTileShimmer extends SearchListTile {
  const _SearchListTileShimmer() : super._(key: null);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: Sizes.size16,
        vertical: Sizes.size8,
      ),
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
        child: const Padding(
          padding: EdgeInsets.all(Sizes.size12),
          child: Row(
            children: [
              // Shimmer image placeholder
              ShimmerBox(
                width: Sizes.size56,
                height: Sizes.size56,
                borderRadius: Sizes.size12,
              ),
              Spacings.hBox12,
              // Shimmer text placeholders
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title shimmer
                    ShimmerBox(),
                    Spacings.vBox8,
                    // Description shimmer line 1
                    ShimmerBox(height: Sizes.size12),
                    Spacings.vBox4,
                    // Description shimmer line 2
                    ShimmerBox(
                      width: Sizes.size200,
                      height: Sizes.size12,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
