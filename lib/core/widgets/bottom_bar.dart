import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:reeepo/core/constants.dart';
import 'package:reeepo/core/extensions/ctx_ex.dart';
import 'package:reeepo/core/widgets/dimensions.dart';

class BottomBar extends StatefulWidget {
  const BottomBar({required this.currentIndex, required this.onTap, super.key});

  final int currentIndex;
  final ValueChanged<int> onTap;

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
    _animation = Tween<double>(begin: 0, end: 1).animate(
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
  const _CustomBottomBar({
    required this.currentIndex,
    required this.onTap,
    required this.previousIndex,
    required this.animation,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final int previousIndex;
  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: const EdgeInsets.only(bottom: Sizes.size40),
        child: Container(
          key: const Key(WidgetKeys.bottomNavBar),
          width: 140,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(Sizes.size40),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 40,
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
                              key: const Key(WidgetKeys.searchTab),
                              icon: Icons.search_outlined,
                              isVisible: currentIndex != 0,
                              onTap: () => onTap(0),
                            ),
                            _BottomBarItem(
                              key: const Key(WidgetKeys.starTab),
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
        ),
      ),
    );
  }
}

class _GooeyHighlight extends StatelessWidget {
  const _GooeyHighlight({
    required this.currentIndex,
    required this.previousIndex,
    required this.animation,
    required this.tabCount,
  });

  final int currentIndex;
  final int previousIndex;
  final Animation<double> animation;
  final int tabCount;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        const barWidth = 140.0;
        final itemWidth = barWidth / tabCount;
        const offset = 1.0;

        // Calculate the center position of each tab
        final startCenter = previousIndex * itemWidth + itemWidth / 2 - offset;
        final endCenter = currentIndex * itemWidth + itemWidth / 2 - offset;

        final clampedAnimation = Tween<double>(
          begin: 0,
          end: 1,
        ).animate(CurvedAnimation(parent: animation, curve: Curves.linear));

        final animValue = clampedAnimation.value.clamp(0.0, 1.0);

        final currentCenter = Tween<double>(
          begin: startCenter,
          end: endCenter,
        ).evaluate(clampedAnimation);

        final stretchRadius = Tween<double>(begin: 24, end: 48).evaluate(
          CurvedAnimation(
            parent: clampedAnimation,
            curve: const Interval(0, 0.4, curve: Curves.easeOut),
          ),
        );

        final normalRadius = Tween<double>(begin: 48, end: 24).evaluate(
          CurvedAnimation(
            parent: clampedAnimation,
            curve: const Interval(0.6, 1, curve: Curves.easeOut),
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
          left: currentCenter - containerWidth / 2,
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
  const _SelectedIconItem({required this.icon, required this.isVisible});

  final IconData icon;
  final bool isVisible;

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
  const _BottomBarItem({
    required this.icon,
    required this.onTap,
    required this.isVisible,
    super.key,
  });

  final IconData icon;
  final VoidCallback onTap;
  final bool isVisible;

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
