import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';

/// Base robot for common app interactions
class AppRobot {
  AppRobot(this.$);
  final PatrolIntegrationTester $;

  /// Pump widget and settle
  Future<void> pumpApp(Widget widget) async {
    await $.pumpWidgetAndSettle(widget);
  }

  /// Wait for widget to appear
  Future<void> waitForWidget(String finder, {Duration? timeout}) async {
    await $.waitUntilVisible(
      find.byKey(Key(finder)),
      timeout: timeout ?? const Duration(seconds: 5),
    );
  }

  /// Tap on widget by key
  Future<void> tapKey(String key) async {
    await $.tap(find.byKey(Key(key)));
    await $.pumpAndSettle();
  }

  /// Tap on text
  Future<void> tapText(String text) async {
    await $.tap(find.text(text));
    await $.pumpAndSettle();
  }

  /// Enter text in search field
  Future<void> enterText(String fieldKey, String text) async {
    await $.enterText(find.byKey(Key(fieldKey)), text);
    await $.pumpAndSettle();
  }

  /// Verify text is displayed
  Future<void> verifyText(String text) async {
    expect(find.text(text), findsOneWidget);
  }

  /// Verify text is not displayed
  Future<void> verifyTextNotPresent(String text) async {
    expect(find.text(text), findsNothing);
  }

  /// Scroll down in a scrollable widget
  Future<void> scroll(String scrollableKey, {int times = 1}) async {
    for (var i = 0; i < times; i++) {
      await $.tester.drag(
        find.byKey(Key(scrollableKey)),
        const Offset(0, -300),
      );
      await $.pumpAndSettle();
    }
  }

  /// Verify widget exists
  Future<void> verifyWidgetExists(String key) async {
    expect(find.byKey(Key(key)), findsOneWidget);
  }

  /// Verify widget doesn't exist
  Future<void> verifyWidgetNotExists(String key) async {
    expect(find.byKey(Key(key)), findsNothing);
  }
}
