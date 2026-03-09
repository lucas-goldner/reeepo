import 'dart:convert';

import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:reeepo/core/application/shared_preferences_provider.dart';
import 'package:reeepo/core/model/repository.dart';
import 'package:reeepo/core/model/shared_prefs_keys.dart';
import 'package:reeepo/features/favorites/store/favorites_store.dart';
import 'package:reeepo/features/repo_detail/model/repo_detail.dart';

class FavoritesFacade {
  static Future<void> fetch({required Ref ref}) async {
    final sharedPreferences = ref.read(sharedPreferencesProvider);
    final favoritesJson = sharedPreferences.getString(
      SharedPrefsKey.favorites.value,
    );

    if (favoritesJson == null) {
      return;
    }

    try {
      final decoded = jsonDecode(favoritesJson) as Map<String, dynamic>;
      final favorites = <RepositoryId, RepoDetail>{};

      for (final entry in decoded.entries) {
        final repoDetail = RepoDetail.fromJson(
          entry.value as Map<String, dynamic>,
        );
        favorites[RepositoryId(entry.key)] = repoDetail;
      }

      ref.read(favoritesStoreProvider.notifier).clear();
      for (final entry in favorites.entries) {
        ref.read(favoritesStoreProvider.notifier).set(entry.key, entry.value);
      }
    } catch (e) {
      // Handle JSON parsing error silently
      return;
    }
  }

  static Future<void> add({
    required Ref ref,
    required RepoDetail repoDetail,
  }) async {
    ref.read(favoritesStoreProvider.notifier).add(repoDetail);

    await _saveFavoritesToPreferences(ref);
  }

  static Future<void> delete({
    required Ref ref,
    required RepositoryId repositoryId,
  }) async {
    ref.read(favoritesStoreProvider.notifier).delete(repositoryId);

    await _saveFavoritesToPreferences(ref);
  }

  static Future<void> _saveFavoritesToPreferences(Ref ref) async {
    final sharedPreferences = ref.read(sharedPreferencesProvider);
    final favorites = ref.read(favoritesStoreProvider);

    final favoritesMap = <String, dynamic>{};
    for (final entry in favorites.entries) {
      favoritesMap[entry.key.value] = entry.value.toJson();
    }

    final favoritesJson = jsonEncode(favoritesMap);
    await sharedPreferences.setString(
      SharedPrefsKey.favorites.value,
      favoritesJson,
    );
  }
}
