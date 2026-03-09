import 'package:patrol/patrol.dart';
import 'package:reeepo/main.dart';

import '../robots/navigation_robot.dart';

void main() {
  patrolTest(
    'Bottom Navigation: User can see and navigate between search and star tabs',
    ($) async {
      // Pump the app
      await $.pumpWidgetAndSettle(const ReeepoApp());

      final navigation = NavigationRobot($);

      // Verify bottom navigation bar is displayed
      await navigation.verifyBottomNavBarDisplayed();

      // Verify search tab is initially selected
      await navigation.verifySearchTabSelected();

      // Navigate to star tab
      await navigation.tapStarTab();
      await $.pumpAndSettle();

      // Verify star tab is now selected
      await navigation.verifyStarTabSelected();

      // Navigate back to search tab
      await navigation.tapSearchTab();
      await $.pumpAndSettle();

      // Verify search tab is selected again
      await navigation.verifySearchTabSelected();
    },
  );
}
