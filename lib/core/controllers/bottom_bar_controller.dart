import 'package:flutter/material.dart';

enum BottomTab {
  search(0),
  favorites(1);

  const BottomTab(this.tabIndex);

  final int tabIndex;

  static BottomTab fromIndex(int index) {
    return BottomTab.values.firstWhere((tab) => tab.tabIndex == index);
  }
}

class BottomBarController extends ChangeNotifier {
  BottomBarController() {
    // Initialize navigator keys for each tab
    for (final tab in BottomTab.values) {
      _navigatorKeys[tab] = GlobalKey<NavigatorState>();
    }
  }

  int _currentIndex = 0;
  final Map<BottomTab, GlobalKey<NavigatorState>> _navigatorKeys = {};
  Map<String, dynamic>? _navigationArgs;

  int get currentIndex => _currentIndex;
  BottomTab get currentTab => BottomTab.fromIndex(_currentIndex);
  Map<String, dynamic>? get navigationArgs => _navigationArgs;

  GlobalKey<NavigatorState>? navigatorKey(BottomTab tab) => _navigatorKeys[tab];

  void setTab(BottomTab tab, {Map<String, dynamic>? args}) {
    _navigationArgs = args;
    if (_currentIndex != tab.tabIndex) {
      _currentIndex = tab.tabIndex;
      notifyListeners();
    }
  }

  void clearNavigationArgs() {
    _navigationArgs = null;
  }

  void setTabByIndex(int index) {
    if (_currentIndex != index &&
        index >= 0 &&
        index < BottomTab.values.length) {
      _currentIndex = index;
      notifyListeners();
    }
  }

  // Navigate to a specific tab and optionally push a route
  void navigateToTab(BottomTab tab, {Widget? page}) {
    setTab(tab);

    if (page != null) {
      Future.delayed(const Duration(milliseconds: 100), () {
        _navigatorKeys[tab]?.currentState?.push(
          MaterialPageRoute<Widget>(builder: (_) => page),
        );
      });
    }
  }

  // Pop to root of current tab
  Future<bool> popToRoot() async {
    final navigator = _navigatorKeys[currentTab]?.currentState;
    if (navigator != null && navigator.canPop()) {
      navigator.popUntil((route) => route.isFirst);
      return true;
    }
    return false;
  }

  // Handle back button press
  Future<bool> onWillPop() async {
    // Try to pop in current tab's navigator
    final navigator = _navigatorKeys[currentTab]?.currentState;
    if (navigator != null && navigator.canPop()) {
      navigator.pop();
      return false;
    }

    // If we're not on search tab, go to search
    if (_currentIndex != 0) {
      setTab(BottomTab.search);
      return false;
    }

    // Allow app to exit
    return true;
  }
}
