import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';
import 'package:reeepo/core/constants.dart';

import 'app_robot.dart';

/// Robot for repository detail screen actions
class DetailRobot extends AppRobot {
  DetailRobot(super.$);

  static const String detailScreenKey = WidgetKeys.detailScreen;
  static const String repositoryNameKey = WidgetKeys.repositoryName;
  static const String repositoryDescriptionKey =
      WidgetKeys.repositoryDescription;
  static const String backButtonKey = WidgetKeys.backButton;
  static const String starButtonKey = WidgetKeys.starButton;

  /// Wait for and verify detail screen is displayed
  Future<void> verifyDetailScreenDisplayed() async {
    // Wait for the detail screen to appear after navigation
    await $.waitUntilVisible(
      find.byKey(const Key(detailScreenKey)),
      timeout: const Duration(seconds: 5),
    );
  }

  /// Verify repository name is displayed
  Future<void> verifyRepositoryNameDisplayed(String name) async {
    await verifyText(name);
  }

  /// Verify repository description is displayed
  Future<void> verifyRepositoryDescriptionDisplayed(String description) async {
    await verifyText(description);
  }

  /// Star a repository
  Future<void> starRepository() async {
    await tapKey(starButtonKey);
  }

  /// Go back to search results
  Future<void> goBack() async {
    await tapKey(backButtonKey);
  }

  /// Verify star button is displayed
  Future<void> verifyStarButtonDisplayed() async {
    await $.waitUntilVisible(
      find.byKey(const Key(starButtonKey)),
      timeout: const Duration(seconds: 5),
    );
  }
}
