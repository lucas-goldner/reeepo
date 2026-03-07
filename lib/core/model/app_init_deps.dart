import 'package:shared_preferences/shared_preferences.dart';

class AppInitDeps {
  final SharedPreferences sharedPreferences;

  const AppInitDeps({required this.sharedPreferences});
}
