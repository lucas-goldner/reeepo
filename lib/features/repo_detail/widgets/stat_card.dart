import 'package:flutter/material.dart';
import 'package:reeepo/core/extensions/ctx_ex.dart';
import 'package:reeepo/core/widgets/dimensions.dart';

class StatCard extends StatelessWidget {
  const StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    super.key,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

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
      child: Column(
        children: [
          Icon(icon, color: color, size: Sizes.size32),
          Spacings.vBox8,
          Text(
            value,
            style: context.textTheme.headlineSmall.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          Spacings.vBox4,
          Text(
            label,
            style: context.textTheme.labelSmall.copyWith(
              color: context.colorScheme.secondary,
            ),
          ),
        ],
      ),
    );
  }
}
