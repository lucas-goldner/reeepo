import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:reeepo/core/extensions/ctx_ex.dart';
import 'package:reeepo/core/widgets/dimensions.dart';
import 'package:reeepo/core/widgets/gradient_box.dart';
import 'package:reeepo/core/widgets/shimmer_box.dart';
import 'package:reeepo/features/repo_detail/model/repo_detail.dart';
import 'package:reeepo/features/repo_detail/widgets/detail_item.dart';
import 'package:reeepo/features/repo_detail/widgets/stat_card.dart';

part 'repo_detail_screen.shimmer.dart';

class RepoDetailScreen extends ConsumerStatefulWidget {
  const RepoDetailScreen({required this.repoDetail, super.key});

  static const routeName = '/detail';

  final RepoDetail repoDetail;

  @override
  ConsumerState<RepoDetailScreen> createState() => _RepoDetailScreenState();
}

class _RepoDetailScreenState extends ConsumerState<RepoDetailScreen> {
  @override
  Widget build(BuildContext context) {
    const loading = false;
    // Mock data for demo purposes
    final mockRepoDetail = RepoDetail(
      id: RepoDetailId('1'),
      fullName: 'flutter/flutter',
      ownerAvatarUrl: 'https://avatars.githubusercontent.com/u/14101776?v=4',
      subscribersCount: 2500,
      repositoryUrl: 'https://github.com/flutter/flutter',
      ownerName: 'Flutter Team',
      licenseName: 'BSD 3-Clause',
      licenseUrl: 'https://github.com/flutter/flutter/blob/master/LICENSE',
      description:
          'Flutter is an open-source framework by Google for building '
          'beautiful, natively compiled, multi-platform applications from '
          'a single codebase.',
      starsCount: 165000,
      forksCount: 27000,
      language: 'Dart',
    );

    final detail = mockRepoDetail;

    final bottomPadding = MediaQuery.paddingOf(context).bottom;

    return GradientBox(
      child: Column(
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
                        // ignore: dead_code
                        ? const ShimmerBox(
                            height: Sizes.size20,
                            borderRadius: Sizes.size8,
                          )
                        : Text(
                            detail.fullName ?? 'Repository',
                            style: context.textTheme.titleMedium.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                  ),
                  // Favorite button
                  Container(
                    padding: const EdgeInsets.all(Sizes.size8),
                    decoration: BoxDecoration(
                      color: context.colorScheme.primary,
                      borderRadius: BorderRadius.circular(Sizes.size8),
                    ),
                    child: const Icon(
                      Icons.star_outline,
                      color: Colors.white,
                      size: Sizes.size20,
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
                    // ignore: dead_code
                    ? const _RepoDetailShimmer()
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Repository icon and info
                          Container(
                            width: Sizes.size80,
                            height: Sizes.size80,
                            decoration: BoxDecoration(
                              color: context.colorScheme.primary,
                              borderRadius: BorderRadius.circular(Sizes.size16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.1),
                                  offset: const Offset(
                                    Sizes.size0,
                                    Sizes.size4,
                                  ),
                                  blurRadius: Sizes.size12,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.folder,
                              size: Sizes.size40,
                              color: Colors.white,
                            ),
                          ),
                          Spacings.vBox16,
                          // Repository name
                          Text(
                            'Flutter',
                            style: context.textTheme.headlineMedium.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Spacings.vBox4,
                          // Owner
                          Text(
                            detail.ownerName ?? 'Unknown Owner',
                            style: context.textTheme.bodyMedium.copyWith(
                              color: context.colorScheme.secondary,
                            ),
                          ),
                          Spacings.vBox32,

                          // Description Section
                          Text(
                            'About',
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
                              detail.description ?? 'No description available',
                              style: context.textTheme.bodyMedium,
                            ),
                          ),
                          Spacings.vBox32,

                          // Stats Section
                          Text(
                            'Repository Stats',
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
                                  label: 'Stars',
                                  value: (detail.starsCount ?? 0).formatted,
                                  color: Colors.amber,
                                ),
                              ),
                              Spacings.hBox12,
                              Expanded(
                                child: StatCard(
                                  icon: Icons.call_split,
                                  label: 'Forks',
                                  value: (detail.forksCount ?? 0).formatted,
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
                                  label: 'Subscribers',
                                  value:
                                      (detail.subscribersCount ?? 0).formatted,
                                  color: Colors.green,
                                ),
                              ),
                            ],
                          ),
                          Spacings.vBox32,

                          // Language & License Section
                          Text(
                            'Details',
                            style: context.textTheme.titleLarge.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Spacings.vBox12,
                          DetailItem(
                            icon: Icons.code,
                            label: 'Language',
                            value: detail.language ?? 'Not specified',
                          ),
                          Spacings.vBox16,
                          DetailItem(
                            icon: Icons.description,
                            label: 'License',
                            value: detail.licenseName ?? 'Not specified',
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
