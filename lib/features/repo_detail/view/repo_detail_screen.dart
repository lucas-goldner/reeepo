import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:reeepo/core/constants.dart';
import 'package:reeepo/core/extensions/ctx_ex.dart';
import 'package:reeepo/core/model/repository.dart';
import 'package:reeepo/core/store/repositories_store.dart';
import 'package:reeepo/core/widgets/dimensions.dart';
import 'package:reeepo/core/widgets/gradient_box.dart';
import 'package:reeepo/core/widgets/shimmer_box.dart';
import 'package:reeepo/features/favorites/store/favorites_store.dart';
import 'package:reeepo/features/favorites/viewmodel/favorites_view_model.dart';
import 'package:reeepo/features/repo_detail/model/repo_detail.dart';
import 'package:reeepo/features/repo_detail/store/repo_detail_store.dart';
import 'package:reeepo/features/repo_detail/viewmodel/repo_detail_view_model.dart';
import 'package:reeepo/features/repo_detail/widgets/detail_item.dart';
import 'package:reeepo/features/repo_detail/widgets/repo_avatar.dart';
import 'package:reeepo/features/repo_detail/widgets/stat_card.dart';

part 'repo_detail_screen.shimmer.dart';

class RepoDetailScreen extends HookConsumerWidget {
  const RepoDetailScreen({
    required this.repoDetailId,
    this.onFavoriteDelete,
    super.key,
  });

  static const routeName = '/detail';

  final String repoDetailId;
  final VoidCallback? onFavoriteDelete;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewPhase = ref.watch(repoDetailViewModelProvider);
    final repoDetails = ref.watch(
      repoDetailProvider(RepoDetailId(repoDetailId)),
    );
    final favorites = ref.watch(favoritesStoreProvider);
    final isFavorited = favorites.containsKey(RepositoryId(repoDetailId));

    useEffect(() {
      scheduleMicrotask(() {
        final repositories = ref.read(repositoriesStoreProvider);
        final repo = repositories[RepositoryId(repoDetailId)];
        ref.read(repoDetailViewModelProvider.notifier).initState(repo: repo);
      });
      return null;
    }, [repoDetailId]);

    final loading = viewPhase.isFetching;
    final bottomPadding = MediaQuery.paddingOf(context).bottom;

    return GradientBox(
      child: Column(
        key: const Key(WidgetKeys.detailScreen),
        children: [
          // Fixed Header Section with Back Button and Full Name
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.all(Sizes.size16),
              child: Row(
                children: [
                  // Back button
                  GestureDetector(
                    key: const Key(WidgetKeys.backButton),
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      padding: const EdgeInsets.all(Sizes.size8),
                      decoration: BoxDecoration(
                        color: context.colorScheme.primary,
                        borderRadius: BorderRadius.circular(Sizes.size8),
                      ),
                      child: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                        size: Sizes.size20,
                      ),
                    ),
                  ),
                  Spacings.hBox16,
                  // Full Name
                  Expanded(
                    child: loading
                        ? const ShimmerBox(
                            height: Sizes.size20,
                            borderRadius: Sizes.size8,
                          )
                        : Text(
                            repoDetails?.fullName ?? context.l10n.repository,
                            style: context.textTheme.titleMedium.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                  ),
                  // Favorite button
                  GestureDetector(
                    key: const Key(WidgetKeys.starButton),
                    onTap: () {
                      if (isFavorited && repoDetails != null) {
                        ref
                            .read(favoritesViewModelProvider.notifier)
                            .removeFavorite(RepositoryId(repoDetailId));
                        onFavoriteDelete?.call();
                      } else if (repoDetails != null) {
                        ref
                            .read(favoritesViewModelProvider.notifier)
                            .addFavorite(repoDetails);
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(Sizes.size8),
                      decoration: BoxDecoration(
                        color: context.colorScheme.primary,
                        borderRadius: BorderRadius.circular(Sizes.size8),
                      ),
                      child: Icon(
                        isFavorited ? Icons.star : Icons.star_outline,
                        color: Colors.white,
                        size: Sizes.size20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Scrollable Content Section
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: Sizes.size16,
                  vertical: Sizes.size24,
                ),
                child: loading
                    ? const _RepoDetailShimmer()
                    : repoDetails == null
                    ? Center(
                        child: Text(
                          context.l10n.failedToLoadDetails,
                          style: context.textTheme.bodyMedium,
                        ),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Repository icon and info
                          RepoAvatar(repoDetails: repoDetails),
                          Spacings.vBox16,
                          // Repository name
                          Text(
                            repoDetails.fullName ?? context.l10n.repository,
                            style: context.textTheme.headlineMedium.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Spacings.vBox4,
                          // Owner
                          Text(
                            repoDetails.ownerName ?? context.l10n.unknownOwner,
                            style: context.textTheme.bodyMedium,
                          ),
                          Spacings.vBox32,

                          // Description Section
                          Text(
                            context.l10n.about,
                            style: context.textTheme.titleLarge.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Spacings.vBox12,
                          Container(
                            padding: const EdgeInsets.all(Sizes.size16),
                            decoration: BoxDecoration(
                              color: context.colorScheme.surface,
                              borderRadius: BorderRadius.circular(Sizes.size12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.08),
                                  offset: const Offset(
                                    Sizes.size0,
                                    Sizes.size2,
                                  ),
                                  blurRadius: Sizes.size8,
                                ),
                              ],
                            ),
                            child: Text(
                              repoDetails.description ??
                                  context.l10n.noDescriptionAvailable,
                              style: context.textTheme.bodyMedium,
                            ),
                          ),
                          Spacings.vBox32,

                          // Stats Section
                          Text(
                            context.l10n.repositoryStats,
                            style: context.textTheme.titleLarge.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Spacings.vBox12,
                          Row(
                            children: [
                              Expanded(
                                child: StatCard(
                                  icon: Icons.star,
                                  label: context.l10n.stars,
                                  value:
                                      (repoDetails.starsCount ?? 0).formatted,
                                  color: Colors.amber,
                                ),
                              ),
                              Spacings.hBox12,
                              Expanded(
                                child: StatCard(
                                  icon: Icons.call_split,
                                  label: context.l10n.forks,
                                  value:
                                      (repoDetails.forksCount ?? 0).formatted,
                                  color: Colors.blue,
                                ),
                              ),
                            ],
                          ),
                          Spacings.vBox12,
                          Row(
                            children: [
                              Expanded(
                                child: StatCard(
                                  icon: Icons.people,
                                  label: context.l10n.subscribers,
                                  value: (repoDetails.subscribersCount ?? 0)
                                      .formatted,
                                  color: Colors.green,
                                ),
                              ),
                            ],
                          ),
                          Spacings.vBox32,

                          // Language & License Section
                          Text(
                            context.l10n.details,
                            style: context.textTheme.titleLarge.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Spacings.vBox12,
                          DetailItem(
                            icon: Icons.code,
                            label: context.l10n.language,
                            value:
                                repoDetails.language ??
                                context.l10n.notSpecified,
                          ),
                          Spacings.vBox16,
                          DetailItem(
                            icon: Icons.description,
                            label: context.l10n.license,
                            value:
                                repoDetails.licenseName ??
                                context.l10n.notSpecified,
                          ),
                          Spacings.vBox40,
                          SizedBox(height: bottomPadding),
                        ],
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

extension _NumberFormatting on int {
  String get formatted {
    if (this >= 1000000) {
      return '${(this / 1000000).toStringAsFixed(1)}M';
    } else if (this >= 1000) {
      return '${(this / 1000).toStringAsFixed(1)}K';
    }
    return toString();
  }
}
