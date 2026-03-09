import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class ScrollDetector extends HookWidget {
  const ScrollDetector({
    required this.child,
    required this.onBottomReached,
    required this.scrollController,
    super.key,
    this.threshold = 0.0,
  });

  final Widget child;
  final VoidCallback onBottomReached;
  final ScrollController scrollController;
  final double threshold;

  @override
  Widget build(BuildContext context) {
    final hasReachedBottom = useState(false);

    useEffect(() {
      void onScroll() {
        if (scrollController.hasClients) {
          final maxScroll = scrollController.position.maxScrollExtent;
          final currentScroll = scrollController.position.pixels;

          if (currentScroll >= (maxScroll - threshold)) {
            if (!hasReachedBottom.value) {
              hasReachedBottom.value = true;
              onBottomReached();
            }
          } else {
            hasReachedBottom.value = false;
          }
        }
      }

      scrollController.addListener(onScroll);
      return () => scrollController.removeListener(onScroll);
    }, [scrollController, threshold]);

    return child;
  }
}
