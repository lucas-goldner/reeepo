import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';
import 'package:reeepo/core/constants.dart';

import 'app_robot.dart';

/// Robot for search-related actions
class SearchRobot extends AppRobot {
  SearchRobot(super.$);

  static const String searchFieldKey = WidgetKeys.searchField;
  static const String searchListKey = WidgetKeys.searchList;
  static const String homeScreenKey = WidgetKeys.homeScreen;
  static const String emptyScreenKey = WidgetKeys.emptyScreen;

  /// Verify home screen is displayed (when search is empty)
  Future<void> verifyHomeScreenDisplayed() async {
    await $.waitUntilVisible(
      find.byKey(const Key(homeScreenKey)),
      timeout: const Duration(seconds: 5),
    );
  }

  /// Verify empty results screen is displayed
  Future<void> verifyEmptyScreenDisplayed() async {
    await $.waitUntilVisible(
      find.byKey(const Key(emptyScreenKey)),
      timeout: const Duration(seconds: 5),
    );
  }

  /// Search for a repository
  Future<void> searchRepository(String query) async {
    await enterText(searchFieldKey, query);
    await Future<void>.delayed(
      const Duration(seconds: 3),
    ); // Wait for search results from API
    await $.pumpAndSettle();
  }

  /// Clear search field
  Future<void> clearSearch() async {
    await $.tap(find.byKey(const Key(searchFieldKey)));
    await $.pumpAndSettle();
    await $.enterText(find.byKey(const Key(searchFieldKey)), '');
    await $.pumpAndSettle();
  }

  /// Verify search results are displayed
  Future<void> verifySearchResultsDisplayed() async {
    // For SliverList, verify it exists in widget tree
    expect(find.byKey(const Key(searchListKey)), findsWidgets);
  }

  /// Verify repository item is displayed in list
  Future<void> verifyRepositoryItemDisplayed(String repositoryName) async {
    await verifyText(repositoryName);
  }

  /// Tap on a repository in the search results
  Future<void> tapRepository(String repositoryName) async {
    await tapText(repositoryName);
  }

  /// Scroll search results
  Future<void> scrollSearchResults({int times = 1}) async {
    await scroll(searchListKey, times: times);
  }
}
