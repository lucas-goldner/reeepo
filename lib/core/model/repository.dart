extension type RepositoryId(String value) {}

class Repository {
  const Repository({
    required this.id,
    required this.name,
    this.fullName,
    this.description,
    this.thumbnailUrl,
    this.owner,
    this.ownerAvatarUrl,
  });

  factory Repository.fromJson(Map<String, dynamic> json) {
    return Repository(
      id: RepositoryId(json['id']?.toString() ?? ''),
      name: (json['name'] as String?) ?? '',
      fullName: json['fullName'] as String?,
      description: json['description'] as String?,
      thumbnailUrl: json['thumbnailUrl'] as String?,
      owner: json['owner'] as String?,
      ownerAvatarUrl: json['ownerAvatarUrl'] as String?,
    );
  }

  final RepositoryId id;
  final String name;
  final String? fullName;
  final String? description;
  final String? thumbnailUrl;
  final String? owner;
  final String? ownerAvatarUrl;

  /// Converts the [Repository] instance to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'id': id.value,
      'name': name,
      'fullName': fullName,
      'description': description,
      'thumbnailUrl': thumbnailUrl,
      'owner': owner,
      'ownerAvatarUrl': ownerAvatarUrl,
    };
  }

  Repository copyWith({
    RepositoryId? id,
    String? name,
    String? fullName,
    String? description,
    String? thumbnailUrl,
    String? owner,
    String? ownerAvatarUrl,
  }) {
    return Repository(
      id: id ?? this.id,
      name: name ?? this.name,
      fullName: fullName ?? this.fullName,
      description: description ?? this.description,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      owner: owner ?? this.owner,
      ownerAvatarUrl: ownerAvatarUrl ?? this.ownerAvatarUrl,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Repository &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          fullName == other.fullName &&
          description == other.description &&
          thumbnailUrl == other.thumbnailUrl &&
          owner == other.owner &&
          ownerAvatarUrl == other.ownerAvatarUrl;

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      fullName.hashCode ^
      description.hashCode ^
      thumbnailUrl.hashCode ^
      owner.hashCode ^
      ownerAvatarUrl.hashCode;

  @override
  String toString() =>
      '''
Repository(
    id: ${id.value},
    name: $name,
    fullName: $fullName,
    description: $description,
    thumbnailUrl: $thumbnailUrl,
    owner: $owner,
    ownerAvatarUrl: $ownerAvatarUrl,
  )''';
}
