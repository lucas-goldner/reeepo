import 'package:flutter_test/flutter_test.dart';
import 'package:reeepo/core/model/repository.dart';

void main() {
  group('RepositoryId Extension Type', () {
    test('RepositoryId wraps String value', () {
      // Given
      final id = RepositoryId('123');

      // Then
      expect(id.value, equals('123'));
    });

    test('RepositoryId can be created with different values', () {
      // Given
      final id1 = RepositoryId('repo1');
      final id2 = RepositoryId('repo2');

      // Then
      expect(id1.value, equals('repo1'));
      expect(id2.value, equals('repo2'));
    });
  });

  group('Repository Model', () {
    test('Repository can be created with all fields', () {
      // Given
      final repository = Repository(
        id: RepositoryId('1'),
        name: 'Flutter App',
        description: 'A great Flutter app',
        thumbnailUrl: 'https://example.com/image.png',
        owner: 'John Doe',
      );

      // Then
      expect(repository.id.value, equals('1'));
      expect(repository.name, equals('Flutter App'));
      expect(repository.description, equals('A great Flutter app'));
      expect(repository.thumbnailUrl, equals('https://example.com/image.png'));
      expect(repository.owner, equals('John Doe'));
    });

    test('Repository can be created with required fields only', () {
      // Given
      final repository = Repository(
        id: RepositoryId('1'),
        name: 'Flutter App',
      );

      // Then
      expect(repository.id.value, equals('1'));
      expect(repository.name, equals('Flutter App'));
      expect(repository.description, isNull);
      expect(repository.thumbnailUrl, isNull);
      expect(repository.owner, isNull);
    });

    test('Repository.fromJson creates instance from JSON', () {
      // Given
      final json = {
        'id': '123',
        'name': 'My Repo',
        'description': 'My description',
        'thumbnailUrl': 'https://example.com/thumb.png',
        'owner': 'Jane',
      };

      // When
      final repository = Repository.fromJson(json);

      // Then
      expect(repository.id.value, equals('123'));
      expect(repository.name, equals('My Repo'));
      expect(repository.description, equals('My description'));
      expect(repository.thumbnailUrl, equals('https://example.com/thumb.png'));
      expect(repository.owner, equals('Jane'));
    });

    test('Repository.fromJson handles missing optional fields', () {
      // Given
      final json = {
        'id': '456',
        'name': 'Another Repo',
      };

      // When
      final repository = Repository.fromJson(json);

      // Then
      expect(repository.id.value, equals('456'));
      expect(repository.name, equals('Another Repo'));
      expect(repository.description, isNull);
      expect(repository.thumbnailUrl, isNull);
      expect(repository.owner, isNull);
    });

    test('Repository.fromJson handles null id', () {
      // Given
      final json = {
        'id': null,
        'name': 'Repo',
      };

      // When
      final repository = Repository.fromJson(json);

      // Then
      expect(repository.id.value, equals(''));
    });

    test('Repository.toJson converts to JSON', () {
      // Given
      final repository = Repository(
        id: RepositoryId('789'),
        name: 'Test Repo',
        description: 'A test repository',
        thumbnailUrl: 'https://example.com/test.png',
        owner: 'Bob',
      );

      // When
      final json = repository.toJson();

      // Then
      expect(json['id'], equals('789'));
      expect(json['name'], equals('Test Repo'));
      expect(json['description'], equals('A test repository'));
      expect(json['thumbnailUrl'], equals('https://example.com/test.png'));
      expect(json['owner'], equals('Bob'));
    });

    test('Repository.copyWith creates new instance with updated fields', () {
      // Given
      final original = Repository(
        id: RepositoryId('1'),
        name: 'Original',
        description: 'Original description',
        owner: 'Alice',
      );

      // When
      final updated = original.copyWith(
        name: 'Updated',
        description: 'Updated description',
      );

      // Then
      expect(updated.id.value, equals('1'));
      expect(updated.name, equals('Updated'));
      expect(updated.description, equals('Updated description'));
      expect(updated.owner, equals('Alice'));
      expect(original.name, equals('Original')); // Original unchanged
    });

    test('Repository.copyWith with id creates new instance', () {
      // Given
      final original = Repository(
        id: RepositoryId('1'),
        name: 'Original',
      );

      // When
      final updated = original.copyWith(id: RepositoryId('2'));

      // Then
      expect(updated.id.value, equals('2'));
      expect(original.id.value, equals('1'));
    });

    test('Repository equality works correctly', () {
      // Given
      final repo1 = Repository(
        id: RepositoryId('1'),
        name: 'Same',
        description: 'Description',
      );
      final repo2 = Repository(
        id: RepositoryId('1'),
        name: 'Same',
        description: 'Description',
      );
      final repo3 = Repository(
        id: RepositoryId('2'),
        name: 'Different',
      );

      // Then
      expect(repo1, equals(repo2));
      expect(repo1, isNot(equals(repo3)));
    });

    test('Repository hashCode is consistent', () {
      // Given
      final repo1 = Repository(
        id: RepositoryId('1'),
        name: 'Test',
      );
      final repo2 = Repository(
        id: RepositoryId('1'),
        name: 'Test',
      );

      // Then
      expect(repo1.hashCode, equals(repo2.hashCode));
    });

    test('Repository toString returns formatted string', () {
      // Given
      final repository = Repository(
        id: RepositoryId('1'),
        name: 'Test Repo',
        description: 'Description',
        thumbnailUrl: 'url',
        owner: 'Owner',
      );

      // When
      final string = repository.toString();

      // Then
      expect(string, contains('Repository('));
      expect(string, contains('id: 1'));
      expect(string, contains('name: Test Repo'));
      expect(string, contains('description: Description'));
      expect(string, contains('thumbnailUrl: url'));
      expect(string, contains('owner: Owner'));
    });
  });
}
