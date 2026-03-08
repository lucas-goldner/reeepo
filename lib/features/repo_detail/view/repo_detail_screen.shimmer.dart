part of 'repo_detail_screen.dart';

class _RepoDetailShimmer extends StatelessWidget {
  const _RepoDetailShimmer();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Repository icon placeholder
        ShimmerBox(
          width: Sizes.size80,
          height: Sizes.size80,
          borderRadius: Sizes.size16,
        ),
        Spacings.vBox16,
        // Repository name placeholder
        ShimmerBox(height: Sizes.size24, borderRadius: Sizes.size8),
        Spacings.vBox4,
        // Owner placeholder
        ShimmerBox(width: Sizes.size200, borderRadius: Sizes.size8),
        Spacings.vBox32,

        // Description Section
        ShimmerBox(
          width: Sizes.size80,
          height: Sizes.size20,
          borderRadius: Sizes.size8,
        ),
        Spacings.vBox12,
        ShimmerBox(height: Sizes.size120, borderRadius: Sizes.size12),
        Spacings.vBox32,

        // Stats Section
        ShimmerBox(
          width: Sizes.size150,
          height: Sizes.size20,
          borderRadius: Sizes.size8,
        ),
        Spacings.vBox12,
        Row(
          children: [
            Expanded(
              child: ShimmerBox(
                height: Sizes.size100,
                borderRadius: Sizes.size12,
              ),
            ),
            Spacings.hBox12,
            Expanded(
              child: ShimmerBox(
                height: Sizes.size100,
                borderRadius: Sizes.size12,
              ),
            ),
          ],
        ),
        Spacings.vBox12,
        ShimmerBox(height: Sizes.size100, borderRadius: Sizes.size12),
        Spacings.vBox32,

        // Details Section
        ShimmerBox(width: 80, height: Sizes.size20, borderRadius: Sizes.size8),
        Spacings.vBox12,
        ShimmerBox(height: Sizes.size60, borderRadius: Sizes.size12),
        Spacings.vBox16,
        ShimmerBox(height: Sizes.size60, borderRadius: Sizes.size12),
        Spacings.vBox40,
      ],
    );
  }
}
