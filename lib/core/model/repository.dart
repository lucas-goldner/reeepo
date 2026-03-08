extension type RepositoryId(String value) {}

class Repository {
  const Repository({
    required this.id,
    required this.name,
    this.description,
    this.thumbnailUrl,
    this.owner,
  });

  factory Repository.fromJson(Map<String, dynamic> json) {
    return Repository(
      id: RepositoryId(json['id']?.toString() ?? ''),
      name: (json['name'] as String?) ?? '',
      description: json['description'] as String?,
      thumbnailUrl: json['thumbnailUrl'] as String?,
      owner: json['owner'] as String?,
    );
  }

  final RepositoryId id;
  final String name;
  final String? description;
  final String? thumbnailUrl;
  final String? owner;

  /// Converts the [Repository] instance to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'id': id.value,
      'name': name,
      'description': description,
      'thumbnailUrl': thumbnailUrl,
      'owner': owner,
    };
  }

  Repository copyWith({
    RepositoryId? id,
    String? name,
    String? description,
    String? thumbnailUrl,
    String? owner,
  }) {
    return Repository(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      owner: owner ?? this.owner,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Repository &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          description == other.description &&
          thumbnailUrl == other.thumbnailUrl &&
          owner == other.owner;

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      description.hashCode ^
      thumbnailUrl.hashCode ^
      owner.hashCode;

  @override
  String toString() =>
      '''
Repository(
    id: ${id.value},
    name: $name,
    description: $description,
    thumbnailUrl: $thumbnailUrl,
    owner: $owner,
  )''';
}
