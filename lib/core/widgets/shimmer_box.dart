import 'package:flutter/material.dart';
import 'package:reeepo/core/extensions/ctx_ex.dart';

class ShimmerBox extends StatelessWidget {
  const ShimmerBox({
    this.width = double.infinity,
    this.height = 16,
    this.borderRadius = 4,
    super.key,
  });

  final double width;
  final double height;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        color: context.colorScheme.onSurface.withValues(alpha: 0.12),
      ),
    );
  }
}
