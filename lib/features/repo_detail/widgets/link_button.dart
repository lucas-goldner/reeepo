import 'package:flutter/material.dart';
import 'package:reeepo/core/extensions/ctx_ex.dart';
import 'package:reeepo/core/widgets/dimensions.dart';

class LinkButton extends StatelessWidget {
  const LinkButton({
    required this.icon,
    required this.label,
    required this.url,
    super.key,
  });

  final IconData icon;
  final String label;
  final String url;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          // TODO: Implement URL opening
        },
        borderRadius: BorderRadius.circular(Sizes.size12),
        child: Container(
          padding: const EdgeInsets.all(Sizes.size16),
          decoration: BoxDecoration(
            color: context.colorScheme.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(Sizes.size12),
            border: Border.all(color: context.colorScheme.primary, width: 1.5),
          ),
          child: Row(
            children: [
              Icon(icon, color: context.colorScheme.primary),
              Spacings.hBox12,
              Expanded(
                child: Text(
                  label,
                  style: context.textTheme.bodyMedium.copyWith(
                    color: context.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: context.colorScheme.primary,
                size: Sizes.size16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
