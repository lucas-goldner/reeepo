extension type RepoDetailId(String value) {}

class RepoDetail {
  const RepoDetail({
    required this.id,
    required this.repositoryUrl,
    required this.ownerName,
    this.licenseName,
    this.licenseUrl,
    this.description,
    this.starsCount,
    this.forksCount,
    this.language,
  });

  factory RepoDetail.fromJson(Map<String, dynamic> json) {
    return RepoDetail(
      id: RepoDetailId(json['id']?.toString() ?? ''),
      repositoryUrl: json['repositoryUrl'] as String? ?? '',
      ownerName: json['ownerName'] as String? ?? '',
      licenseName: json['licenseName'] as String?,
      licenseUrl: json['licenseUrl'] as String?,
      description: json['description'] as String?,
      starsCount: json['starsCount'] as int?,
      forksCount: json['forksCount'] as int?,
      language: json['language'] as String?,
    );
  }

  final RepoDetailId id;
  final String repositoryUrl;
  final String ownerName;
  final String? licenseName;
  final String? licenseUrl;
  final String? description;
  final int? starsCount;
  final int? forksCount;
  final String? language;

  Map<String, dynamic> toJson() {
    return {
      'id': id.value,
      'repositoryUrl': repositoryUrl,
      'ownerName': ownerName,
      'licenseName': licenseName,
      'licenseUrl': licenseUrl,
      'description': description,
      'starsCount': starsCount,
      'forksCount': forksCount,
      'language': language,
    };
  }

  RepoDetail copyWith({
    RepoDetailId? id,
    String? repositoryUrl,
    String? ownerName,
    String? licenseName,
    String? licenseUrl,
    String? description,
    int? starsCount,
    int? forksCount,
    String? language,
  }) {
    return RepoDetail(
      id: id ?? this.id,
      repositoryUrl: repositoryUrl ?? this.repositoryUrl,
      ownerName: ownerName ?? this.ownerName,
      licenseName: licenseName ?? this.licenseName,
      licenseUrl: licenseUrl ?? this.licenseUrl,
      description: description ?? this.description,
      starsCount: starsCount ?? this.starsCount,
      forksCount: forksCount ?? this.forksCount,
      language: language ?? this.language,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RepoDetail &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          repositoryUrl == other.repositoryUrl &&
          ownerName == other.ownerName &&
          licenseName == other.licenseName &&
          licenseUrl == other.licenseUrl &&
          description == other.description &&
          starsCount == other.starsCount &&
          forksCount == other.forksCount &&
          language == other.language;

  @override
  int get hashCode =>
      id.hashCode ^
      repositoryUrl.hashCode ^
      ownerName.hashCode ^
      licenseName.hashCode ^
      licenseUrl.hashCode ^
      description.hashCode ^
      starsCount.hashCode ^
      forksCount.hashCode ^
      language.hashCode;

  @override
  String toString() =>
      '''
RepoDetail(
    id: ${id.value},
    repositoryUrl: $repositoryUrl,
    ownerName: $ownerName,
    licenseName: $licenseName,
    licenseUrl: $licenseUrl,
    description: $description,
    starsCount: $starsCount,
    forksCount: $forksCount,
    language: $language,
  )''';
}
