import 'package:flutter/material.dart';
import 'package:reeepo/core/controllers/bottom_bar_controller.dart';
import 'package:reeepo/core/widgets/bottom_bar.dart';
import 'package:reeepo/core/widgets/dimensions.dart';
import 'package:reeepo/core/widgets/gradient_box.dart';
import 'package:reeepo/features/favorites/navigation/favorites_navigator.dart';
import 'package:reeepo/features/search/navigation/search_navigator.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  late final BottomBarController _bottomBarController;
  late final ScrollController _searchScrollController;
  late final ScrollController _favoritesScrollController;

  @override
  void initState() {
    super.initState();
    _bottomBarController = BottomBarController();
    _searchScrollController = ScrollController();
    _favoritesScrollController = ScrollController();
  }

  @override
  void dispose() {
    _bottomBarController.dispose();
    _searchScrollController.dispose();
    _favoritesScrollController.dispose();
    super.dispose();
  }

  Widget _buildTabNavigator(int index) {
    switch (index) {
      case 0:
        return SearchNavigator(
          scrollController: _searchScrollController,
          navigatorKey: _bottomBarController.navigatorKey(BottomTab.search)!,
        );
      case 1:
        return FavoritesNavigator(scrollController: _favoritesScrollController);
      default:
        throw Exception('Invalid index: $index');
    }
  }

  void _resetTabToRoot(int tabIndex) {
    switch (tabIndex) {
      case 0:
        // Search tab - pop to root and scroll to top
        SearchNavigator.popToRoot(
          _bottomBarController.navigatorKey(BottomTab.search),
        );
        if (_searchScrollController.hasClients &&
            _searchScrollController.offset > 0) {
          _searchScrollController.animateTo(
            0,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        }
      case 1:
        // Favorites tab - pop to root and scroll to top
        FavoritesNavigator.popToRoot();
        if (_favoritesScrollController.hasClients) {
          _favoritesScrollController.animateTo(
            0,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        }
    }
  }

  void _onOtherTabSelected(int index) {
    _bottomBarController.setTabByIndex(index);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _bottomBarController,
      builder: (context, child) {
        final body = IndexedStack(
          index: _bottomBarController.currentIndex,
          children: [_buildTabNavigator(0), _buildTabNavigator(1)],
        );

        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) async {
            if (!didPop) {
              final shouldPop = await _bottomBarController.onWillPop();
              if (shouldPop && context.mounted) {
                Navigator.of(context).pop();
              }
            }
          },
          child: GradientBox(
            child: Scaffold(
              extendBodyBehindAppBar: true,
              backgroundColor: Colors.transparent,
              body: Stack(
                children: [
                  body,
                  Positioned(
                    bottom: Sizes.size0,
                    left: Sizes.size0,
                    right: Sizes.size0,
                    child: BottomBar(
                      currentIndex: _bottomBarController.currentIndex,
                      onTap: (index) {
                        if (index == _bottomBarController.currentIndex) {
                          // Tapped on already selected tab - reset to root
                          _resetTabToRoot(index);
                        } else {
                          _onOtherTabSelected(index);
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
