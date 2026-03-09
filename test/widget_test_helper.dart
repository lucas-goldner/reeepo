import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:reeepo/core/application/shared_preferences_provider.dart';
import 'package:reeepo/core/theme/theme.dart';
import 'package:reeepo/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers/fake/fake_shared_preferences.dart';

class WidgetTestHelper {
  static void _initializeTestEnvironment() {
    SharedPreferences.setMockInitialValues({});
    WidgetsBinding.instance.deferFirstFrame();
  }

  static Widget buildTestApp({
    required Widget child,
    List<dynamic>? additionalOverrides,
  }) {
    _initializeTestEnvironment();

    final overrides = <dynamic>[
      sharedPreferencesProvider.overrideWithValue(FakeSharedPreferences()),
      if (additionalOverrides != null) ...additionalOverrides,
    ];

    return ProviderScope(
      overrides: overrides.cast(),
      child: MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        theme: AppTheme.lightTheme,
        home: child,
      ),
    );
  }
}

extension CommonFinderExtensions on CommonFinders {
  Finder byLocalizedText(String Function(BuildContext) text) {
    return find.byElementPredicate((element) {
      final widget = element.widget;
      if (widget is Text && widget.data != null) {
        return widget.data == text(element);
      }
      return false;
    });
  }
}
