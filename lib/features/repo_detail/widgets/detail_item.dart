import 'package:flutter/material.dart';
import 'package:reeepo/core/extensions/ctx_ex.dart';
import 'package:reeepo/core/widgets/dimensions.dart';

class DetailItem extends StatelessWidget {
  const DetailItem({
    required this.icon,
    required this.label,
    required this.value,
    super.key,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(Sizes.size16),
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        borderRadius: BorderRadius.circular(Sizes.size12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            offset: const Offset(Sizes.size0, Sizes.size2),
            blurRadius: Sizes.size8,
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: context.colorScheme.primary),
          Spacings.hBox16,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: context.textTheme.labelMedium.copyWith(
                    color: context.colorScheme.secondary,
                  ),
                ),
                Spacings.vBox4,
                Text(value, style: context.textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
