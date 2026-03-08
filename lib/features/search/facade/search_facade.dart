import 'package:hooks_riverpod/hooks_riverpod.dart';

class SearchFacade {
  static Future<void> searchRepositories({
    required Ref ref,
    required String query,
  }) async {
    print('Searching for repositories with query: $query');
    await Future<void>.delayed(const Duration(seconds: 1));
    print('FETCHED REPOS');
  }
}
