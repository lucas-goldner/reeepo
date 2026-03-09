import 'package:flutter/material.dart';
import 'package:reeepo/core/extensions/ctx_ex.dart';

class GradientBox extends StatelessWidget {
  const GradientBox({
    super.key,
    this.child,
    this.padding = EdgeInsets.zero,
    this.margin = EdgeInsets.zero,
    this.borderRadius = BorderRadius.zero,
    this.height = double.infinity,
    this.width = double.infinity,
  });

  final Widget? child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;
  final BorderRadiusGeometry borderRadius;
  final double? height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        gradient: context.gradients.primaryGradient,
        borderRadius: borderRadius as BorderRadius,
      ),
      child: child,
    );
  }
}
