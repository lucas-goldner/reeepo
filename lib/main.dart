import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:reeepo/core/application/shared_preferences_provider.dart';
import 'package:reeepo/core/flavors.dart';
import 'package:reeepo/core/screen/root_screen.dart';
import 'package:reeepo/core/theme/theme.dart';
import 'package:reeepo/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Flavor.setEnvironment(appFlavor ?? Configs.dev.flavor);
  WidgetsFlutterBinding.ensureInitialized();
  WidgetsBinding.instance.deferFirstFrame();
  runApp(const ProviderScope(child: ReeepoApp()));
}

class ReeepoApp extends ConsumerStatefulWidget {
  const ReeepoApp({super.key});

  @override
  ConsumerState<ReeepoApp> createState() => _ReeepoAppState();
}

class _ReeepoAppState extends ConsumerState<ReeepoApp> {
  Future<SharedPreferences>? _appLoader;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _appLoader ??= _loadApp(ref);
  }

  Future<SharedPreferences> _loadApp(WidgetRef ref) async {
    final sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences;
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<SharedPreferences>(
    future: _appLoader,
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.done) {
        if (!WidgetsBinding.instance.firstFrameRasterized) {
          WidgetsBinding.instance.allowFirstFrame();
        }

        return ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(snapshot.requireData),
          ],
          child: MaterialApp(
            restorationScopeId: 'japanana',
            debugShowCheckedModeBanner:
                Flavor.getCurrentEnvironment == Configs.dev.flavor,
            title: 'Reeepo',
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            home: const RootScreen(),
          ),
        );
      }

      return const SizedBox.shrink();
    },
  );
}
