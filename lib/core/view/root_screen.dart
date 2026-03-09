import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:reeepo/core/controllers/bottom_bar_controller.dart';
import 'package:reeepo/core/viewmodel/root_view_model.dart';
import 'package:reeepo/core/widgets/bottom_bar.dart';
import 'package:reeepo/core/widgets/dimensions.dart';
import 'package:reeepo/core/widgets/gradient_box.dart';
import 'package:reeepo/features/favorites/navigation/favorites_navigator.dart';
import 'package:reeepo/features/search/navigation/search_navigator.dart';

class RootScreen extends HookConsumerWidget {
  const RootScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(rootViewModelProvider);
    final bottomBarController = useMemoized(BottomBarController.new);
    final searchScrollController = useMemoized(ScrollController.new);
    final favoritesScrollController = useMemoized(ScrollController.new);

    // Initialize favorites and allow first frame when done
    useEffect(() {
      scheduleMicrotask(() {
        ref.read(rootViewModelProvider.notifier).initState().then((_) {
          if (!WidgetsBinding.instance.firstFrameRasterized) {
            WidgetsBinding.instance.allowFirstFrame();
          }
        });
      });
      return null;
    }, []);

    Widget buildTabNavigator(int index) {
      switch (index) {
        case 0:
          return SearchNavigator(
            scrollController: searchScrollController,
            navigatorKey: bottomBarController.navigatorKey(BottomTab.search)!,
          );
        case 1:
          return FavoritesNavigator(
            scrollController: favoritesScrollController,
          );
        default:
          throw Exception('Invalid index: $index');
      }
    }

    void resetTabToRoot(int tabIndex) {
      switch (tabIndex) {
        case 0:
          // Search tab - pop to root and scroll to top
          SearchNavigator.popToRoot(
            bottomBarController.navigatorKey(BottomTab.search),
          );
          if (searchScrollController.hasClients &&
              searchScrollController.offset > 0) {
            searchScrollController.animateTo(
              0,
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
            );
          }
        case 1:
          // Favorites tab - pop to root and scroll to top
          FavoritesNavigator.popToRoot();
          if (favoritesScrollController.hasClients) {
            favoritesScrollController.animateTo(
              0,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
            );
          }
      }
    }

    void onOtherTabSelected(int index) {
      bottomBarController.setTabByIndex(index);
    }

    return ListenableBuilder(
      listenable: bottomBarController,
      builder: (context, child) {
        final body = IndexedStack(
          index: bottomBarController.currentIndex,
          children: [buildTabNavigator(0), buildTabNavigator(1)],
        );

        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) async {
            if (!didPop) {
              final shouldPop = await bottomBarController.onWillPop();
              if (shouldPop && context.mounted) {
                Navigator.of(context).pop();
              }
            }
          },
          child: GradientBox(
            child: Scaffold(
              extendBodyBehindAppBar: true,
              resizeToAvoidBottomInset: false,
              backgroundColor: Colors.transparent,
              body: Stack(
                children: [
                  body,
                  Positioned(
                    bottom: Sizes.size0,
                    left: Sizes.size0,
                    right: Sizes.size0,
                    child: BottomBar(
                      currentIndex: bottomBarController.currentIndex,
                      onTap: (index) {
                        if (index == bottomBarController.currentIndex) {
                          // Tapped on already selected tab - reset to root
                          resetTabToRoot(index);
                        } else {
                          onOtherTabSelected(index);
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
