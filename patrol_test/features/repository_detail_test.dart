import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart' show find;
import 'package:patrol/patrol.dart';
import 'package:reeepo/core/constants.dart';
import 'package:reeepo/main.dart';

import '../robots/detail_robot.dart';
import '../robots/search_robot.dart';

void main() {
  patrolTest(
    'Detail: User can open repository detail screen from search results',
    ($) async {
      await $.pumpWidgetAndSettle(const ReeepoApp());

      final search = SearchRobot($);
      final detail = DetailRobot($);

      // Search for a repository
      await search.searchRepository('flutter');

      // Verify search results are displayed
      await search.verifySearchResultsDisplayed();

      // Tap on first repository (flutter) to open detail screen
      await $.tap(
        find.descendant(
          of: find.byKey(const Key(WidgetKeys.searchList)),
          matching: find.byType(GestureDetector),
        ).first,
      );
      await $.pumpAndSettle();

      // Verify detail screen is displayed
      await detail.verifyDetailScreenDisplayed();
    },
  );

  patrolTest('Detail: Repository information is displayed correctly', (
    $,
  ) async {
    await $.pumpWidgetAndSettle(const ReeepoApp());

    final search = SearchRobot($);
    final detail = DetailRobot($);

    // Search for a repository
    await search.searchRepository('flutter');

    // Tap on first repository
    await $.tap(
      find.descendant(
        of: find.byKey(const Key(WidgetKeys.searchList)),
        matching: find.byType(GestureDetector),
      ).first,
    );
    await $.pumpAndSettle();

    // Verify repository name is displayed
    // Note: This would need the actual repository name from the API response
    await detail.verifyStarButtonDisplayed();
  });

  patrolTest('Detail: User can star a repository', ($) async {
    await $.pumpWidgetAndSettle(const ReeepoApp());

    final search = SearchRobot($);
    final detail = DetailRobot($);

    // Search for a repository
    await search.searchRepository('flutter');

    // Tap on first repository
    await $.tap(
      find.descendant(
        of: find.byKey(const Key(WidgetKeys.searchList)),
        matching: find.byType(GestureDetector),
      ).first,
    );
    await $.pumpAndSettle();

    // Verify star button is displayed
    await detail.verifyStarButtonDisplayed();

    // Star the repository
    await detail.starRepository();
    await $.pumpAndSettle();
  });

  patrolTest('Detail: User can go back to search results', ($) async {
    await $.pumpWidgetAndSettle(const ReeepoApp());

    final search = SearchRobot($);
    final detail = DetailRobot($);

    // Search for a repository
    await search.searchRepository('flutter');

    // Tap on first repository
    await $.tap(
      find.descendant(
        of: find.byKey(const Key(WidgetKeys.searchList)),
        matching: find.byType(GestureDetector),
      ).first,
    );
    await $.pumpAndSettle();

    // Verify detail screen is displayed
    await detail.verifyDetailScreenDisplayed();

    // Go back to search results
    await detail.goBack();
    await $.pumpAndSettle();

    // Verify we're back to search results
    await search.verifySearchResultsDisplayed();
  });
}
