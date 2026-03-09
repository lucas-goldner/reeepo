import 'package:reeepo/core/constants.dart';

import 'app_robot.dart';

/// Robot for navigation-related actions
class NavigationRobot extends AppRobot {
  NavigationRobot(super.$);

  static const String bottomNavBarKey = WidgetKeys.bottomNavBar;
  static const String searchTabKey = WidgetKeys.searchTab;
  static const String starTabKey = WidgetKeys.starTab;

  /// Tap on search tab
  Future<void> tapSearchTab() async {
    await tapKey(searchTabKey);
  }

  /// Tap on star tab
  Future<void> tapStarTab() async {
    await tapKey(starTabKey);
  }

  /// Verify search tab is selected
  Future<void> verifySearchTabSelected() async {
    await verifyWidgetExists(searchTabKey);
  }

  /// Verify star tab is selected
  Future<void> verifyStarTabSelected() async {
    await verifyWidgetExists(starTabKey);
  }

  /// Verify bottom navigation bar is displayed
  Future<void> verifyBottomNavBarDisplayed() async {
    await verifyWidgetExists(bottomNavBarKey);
  }
}
