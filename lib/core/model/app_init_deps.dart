import 'package:shared_preferences/shared_preferences.dart';

class AppInitDeps {
  const AppInitDeps({required this.sharedPreferences});

  final SharedPreferences sharedPreferences;
}
