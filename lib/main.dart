import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:reeepo/core/application/shared_preferences_provider.dart';
import 'package:reeepo/core/flavors.dart';
import 'package:reeepo/core/model/app_init_deps.dart';
import 'package:reeepo/core/theme/theme.dart';
import 'package:reeepo/core/view/root_screen.dart';
import 'package:reeepo/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Flavor.setEnvironment(appFlavor ?? Configs.dev.flavor);
  WidgetsFlutterBinding.ensureInitialized();
  WidgetsBinding.instance.deferFirstFrame();
  runApp(const ReeepoApp());
}

class ReeepoApp extends ConsumerStatefulWidget {
  const ReeepoApp({super.key});

  @override
  ConsumerState<ReeepoApp> createState() => _ReeepoAppState();
}

class _ReeepoAppState extends ConsumerState<ReeepoApp> {
  Future<AppInitDeps>? _appLoader;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _appLoader ??= _loadApp(ref);
  }

  Future<AppInitDeps> _loadApp(WidgetRef ref) async {
    final sharedPreferences = await SharedPreferences.getInstance();
    return AppInitDeps(sharedPreferences: sharedPreferences);
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<AppInitDeps>(
    future: _appLoader,
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.done) {
        return ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(
              snapshot.requireData.sharedPreferences,
            ),
          ],
          child: MaterialApp(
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
