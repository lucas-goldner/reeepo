import 'package:flutter/material.dart';
import 'package:reeepo/core/extensions/ctx_ex.dart';

class ShimmerBox extends StatefulWidget {
  final double width;
  final double height;
  final double borderRadius;
  final Animation<double>? externalAnimation;

  const ShimmerBox({
    this.width = double.infinity,
    this.height = 16,
    this.borderRadius = 4,
    this.externalAnimation,
    super.key,
  });

  @override
  State<ShimmerBox> createState() => _ShimmerBoxState();
}

class _ShimmerBoxState extends State<ShimmerBox>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    if (widget.externalAnimation == null) {
      _controller = AnimationController(
        duration: const Duration(milliseconds: 1500),
        vsync: this,
      )..repeat(reverse: true);
      _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller);
    }
  }

  @override
  void dispose() {
    if (widget.externalAnimation == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final animation = widget.externalAnimation ?? _animation;
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return _ShimmerBox(
          width: widget.width,
          height: widget.height,
          borderRadius: widget.borderRadius,
          animation: animation,
        );
      },
    );
  }
}

class _ShimmerBox extends StatelessWidget {
  const _ShimmerBox({
    required this.width,
    required this.height,
    required this.borderRadius,
    required this.animation,
  });

  final double width;
  final double height;
  final double borderRadius;
  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            context.colorScheme.onSurface.withValues(alpha: 0.08),
            context.colorScheme.onSurface.withValues(alpha: 0.15),
            context.colorScheme.onSurface.withValues(alpha: 0.08),
          ],
          stops: [
            (animation.value - 0.3).clamp(0.0, 1.0),
            animation.value.clamp(0.0, 1.0),
            (animation.value + 0.3).clamp(0.0, 1.0),
          ],
        ),
      ),
    );
  }
}
