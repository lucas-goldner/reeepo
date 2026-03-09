import 'package:patrol/patrol.dart';
import 'package:reeepo/main.dart';

import '../robots/navigation_robot.dart';
import '../robots/search_robot.dart';

void main() {
  patrolTest('Search: Home screen is displayed when search field is empty', (
    $,
  ) async {
    await $.pumpWidgetAndSettle(const ReeepoApp());

    final search = SearchRobot($);
    final navigation = NavigationRobot($);

    // Verify we're on search tab
    await navigation.verifySearchTabSelected();

    // Verify home screen is displayed (no search text)
    await search.verifyHomeScreenDisplayed();
  });

  patrolTest('Search: User can search for repositories', ($) async {
    await $.pumpWidgetAndSettle(const ReeepoApp());

    final search = SearchRobot($);

    // Search for a repository
    await search.searchRepository('flutter');

    // Verify search results are displayed
    await search.verifySearchResultsDisplayed();
  });

  patrolTest(
    'Search: Empty state is displayed when search returns no results',
    ($) async {
      await $.pumpWidgetAndSettle(const ReeepoApp());

      final search = SearchRobot($);

      // Search for a repository that doesn't exist
      await search.searchRepository('xyzabc123notreal');

      // Verify empty screen is displayed
      await search.verifyEmptyScreenDisplayed();
    },
  );

}
