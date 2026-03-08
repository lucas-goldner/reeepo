import 'package:flutter/material.dart';
import 'package:reeepo/core/extensions/ctx_ex.dart';
import 'package:reeepo/core/widgets/dimensions.dart';
import 'package:reeepo/features/repo_detail/model/repo_detail.dart';

class RepoAvatar extends StatelessWidget {
  const RepoAvatar({required this.repoDetails, super.key});

  final RepoDetail repoDetails;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Sizes.size80,
      height: Sizes.size80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Sizes.size16),
        boxShadow: repoDetails.ownerAvatarUrl != null
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  offset: const Offset(Sizes.size0, Sizes.size4),
                  blurRadius: Sizes.size12,
                ),
              ]
            : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(Sizes.size16),
        child: repoDetails.ownerAvatarUrl != null
            ? Image.network(
                repoDetails.ownerAvatarUrl!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return ColoredBox(
                    color: context.colorScheme.primary,
                    child: const Icon(
                      Icons.folder,
                      size: Sizes.size40,
                      color: Colors.white,
                    ),
                  );
                },
              )
            : ColoredBox(
                color: context.colorScheme.primary,
                child: const Icon(
                  Icons.folder,
                  size: Sizes.size40,
                  color: Colors.white,
                ),
              ),
      ),
    );
  }
}
