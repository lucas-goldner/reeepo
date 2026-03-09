extension type const Query(String value) implements String {
  Query.empty() : this('');

  bool get isEmpty => value.isEmpty;

  bool get isNotEmpty => value.isNotEmpty;
}
