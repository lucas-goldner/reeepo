import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:reeepo/core/application/shared_preferences_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WidgetTestHelper {
  static void _initializeTestEnvironment() {
    SharedPreferences.setMockInitialValues({});
    WidgetsBinding.instance.deferFirstFrame();
  }

  static Widget buildTestApp({
    required Widget child,
    SharedPreferences? prefs,
  }) {
    _initializeTestEnvironment();

    if (prefs != null) {
      return ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        child: child,
      );
    }

    return ProviderScope(child: child);
  }
}
