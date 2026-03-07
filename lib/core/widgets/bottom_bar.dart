import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:reeepo/core/extensions/ctx_ex.dart';
import 'package:reeepo/core/widgets/dimensions.dart';

class BottomBar extends StatefulWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const BottomBar({super.key, required this.currentIndex, required this.onTap});

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;
  int _previousIndex = 0;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOutCubic,
      ),
    );
  }

  @override
  void didUpdateWidget(BottomBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex != widget.currentIndex) {
      _previousIndex = oldWidget.currentIndex;
      _animationController.forward(from: 0);
      HapticFeedback.lightImpact();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _CustomBottomBar(
      currentIndex: widget.currentIndex,
      onTap: widget.onTap,
      previousIndex: _previousIndex,
      animation: _animation,
    );
  }
}

class _CustomBottomBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final int previousIndex;
  final Animation<double> animation;

  const _CustomBottomBar({
    required this.currentIndex,
    required this.onTap,
    required this.previousIndex,
    required this.animation,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: Spacings.insetsH80.copyWith(bottom: Sizes.size40),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Sizes.size40),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 40,
            spreadRadius: 0,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(Sizes.size40),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.7),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withValues(alpha: 0.3),
                  Colors.white.withValues(alpha: 0.15),
                ],
              ),
              borderRadius: BorderRadius.circular(Sizes.size40),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.2),
                width: 1,
              ),
            ),
            child: SizedBox(
              height: Sizes.size60,
              child: AnimatedBuilder(
                animation: animation,
                builder: (context, child) => Stack(
                  children: [
                    _GooeyHighlight(
                      currentIndex: currentIndex,
                      previousIndex: previousIndex,
                      animation: animation,
                      tabCount: 2,
                    ),
                    Row(
                      children: [
                        _SelectedIconItem(
                          icon: Icons.search,
                          isVisible: currentIndex == 0,
                        ),
                        _SelectedIconItem(
                          icon: Icons.favorite,
                          isVisible: currentIndex == 1,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        _BottomBarItem(
                          icon: Icons.search_outlined,
                          isVisible: currentIndex != 0,
                          onTap: () => onTap(0),
                        ),
                        _BottomBarItem(
                          icon: Icons.favorite_outline,
                          isVisible: currentIndex != 1,
                          onTap: () => onTap(1),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GooeyHighlight extends StatelessWidget {
  final int currentIndex;
  final int previousIndex;
  final Animation<double> animation;
  final int tabCount;

  const _GooeyHighlight({
    required this.currentIndex,
    required this.previousIndex,
    required this.animation,
    required this.tabCount,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final screenWidth =
            MediaQuery.of(context).size.width - (Sizes.size80 * 2);
        final itemWidth = screenWidth / tabCount;

        final startPosition =
            previousIndex * itemWidth + (itemWidth - Sizes.size48) / 2;
        final endPosition =
            currentIndex * itemWidth + (itemWidth - Sizes.size48) / 2;

        final clampedAnimation = Tween<double>(
          begin: 0.0,
          end: 1.0,
        ).animate(CurvedAnimation(parent: animation, curve: Curves.linear));

        final animValue = clampedAnimation.value.clamp(0.0, 1.0);

        final currentPosition = Tween<double>(
          begin: startPosition,
          end: endPosition,
        ).evaluate(clampedAnimation);

        final stretchRadius = Tween<double>(begin: 24.0, end: 48.0).evaluate(
          CurvedAnimation(
            parent: clampedAnimation,
            curve: const Interval(0.0, 0.4, curve: Curves.easeOut),
          ),
        );

        final normalRadius = Tween<double>(begin: 48.0, end: 24.0).evaluate(
          CurvedAnimation(
            parent: clampedAnimation,
            curve: const Interval(0.6, 1.0, curve: Curves.easeOut),
          ),
        );

        final currentRadius = animValue < 0.4
            ? stretchRadius
            : animValue > 0.6
                ? normalRadius
                : 48.0;

        // Stretch horizontally for gooey effect, keep height constant
        final containerWidth = currentRadius * 2;

        return Positioned(
          left: currentPosition - (containerWidth - Sizes.size48) / 2,
          top: (Sizes.size60 - Sizes.size48) / 2,
          child: Container(
            width: containerWidth,
            height: Sizes.size48,
            decoration: BoxDecoration(
              color: context.colorScheme.primary,
              borderRadius: BorderRadius.circular(currentRadius),
              boxShadow: [
                BoxShadow(
                  color: context.colorScheme.primary.withValues(alpha: 0.4),
                  blurRadius: 8,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SelectedIconItem extends StatelessWidget {
  final IconData icon;
  final bool isVisible;

  const _SelectedIconItem({required this.icon, required this.isVisible});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: AnimatedOpacity(
        opacity: isVisible ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 300),
        child: SizedBox(
          height: Sizes.size60,
          child: Center(
            child: Icon(
              icon,
              size: Sizes.size24,
              color: context.colorScheme.surface,
            ),
          ),
        ),
      ),
    );
  }
}

class _BottomBarItem extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool isVisible;

  const _BottomBarItem({
    required this.icon,
    required this.onTap,
    required this.isVisible,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: AnimatedOpacity(
        opacity: isVisible ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 300),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: SizedBox(
            height: Sizes.size60,
            child: Center(
              child: Icon(
                icon,
                size: Sizes.size24,
                color: context.colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
