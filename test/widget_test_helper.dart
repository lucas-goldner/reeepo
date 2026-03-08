import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:http/http.dart' as http;

import 'package:reeepo/core/application/api_client_provider.dart';
import 'package:reeepo/core/application/shared_preferences_provider.dart';
import 'package:reeepo/core/http/client/api_client_impl.dart';
import 'package:reeepo/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers/fake/fake_http_client.dart';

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

    final fakeHttpClient = FakeHttpClient(responses: []);
    // Provide a default empty response for search queries
    fakeHttpClient.responses.add(
      http.Response(
        '{"total_count": 0, "incomplete_results": false, "items": []}',
        200,
      ),
    );

    final overrides = <Object>[
      if (prefs != null) sharedPreferencesProvider.overrideWithValue(prefs),
      apiClientProvider.overrideWithValue(
        ApiClientImpl(
          httpClient: fakeHttpClient,
          baseUrl: 'https://api.github.com',
        ),
      ),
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
