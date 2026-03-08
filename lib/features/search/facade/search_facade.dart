import 'package:hooks_riverpod/hooks_riverpod.dart';

class SearchFacade {
  static Future<void> searchRepositories({
    required Ref ref,
    required String query,
  }) async {
    await Future<void>.delayed(const Duration(seconds: 1));
  }
}
