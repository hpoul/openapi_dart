import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:openapi_code_builder_example/src/api/oneof.openapi.dart';
import 'package:test/test.dart';

void main() {
  test('409 dispatches by code and serializes the typed arguments', () {
    const nameInUse = {
      'code': 'name-in-use',
      'message': null,
      'arguments': {
        'id': '01234567-89ab-4cde-8f01-23456789abcd',
        'name': 'Rex',
      },
    };
    const reserved = {
      'code': 'pet-reserved',
      'message': 'Already reserved',
      'arguments': {'reservedBy': 'Tim', 'until': '2026-03-01T10:00:00.000Z'},
    };
    String describe(UpdatePetResponseBody409 body) => switch (body) {
      UpdatePetResponseBody409NameInUse(:final arguments) => arguments.name,
      UpdatePetResponseBody409PetReserved(:final arguments) =>
        arguments.reservedBy,
    };

    final first = UpdatePetResponseBody409.fromJson(nameInUse);
    final second = UpdatePetResponseBody409.fromJson(reserved);
    expect((first as UpdatePetResponseBody409NameInUse).message, isNull);
    final missing = {...nameInUse}..remove('message');
    expect(
      () => UpdatePetResponseBody409.fromJson(missing),
      throwsA(isA<MissingRequiredKeysException>()),
    );
    expect(describe(first), 'Rex');
    expect(describe(second), 'Tim');
    expect(
      jsonDecode(jsonEncode(UpdatePetResponse409.response409(first).bodyJson)),
      nameInUse,
    );
    expect(
      jsonDecode(jsonEncode(UpdatePetResponse409.response409(second).bodyJson)),
      reserved,
    );
  });

  test('aliases keep their wire values and the component keeps its name', () {
    expect(Animal.fromJson({'animalType': 'cat'}), const Animal.cat());
    expect(const Animal.cat(), isA<AnimalCat2>());
    expect(const Animal.kitten().toJson(), {
      'animalType': 'kitten',
      'lives': 9,
    });
    for (final tag in ['cat', 'kitten']) {
      final json = {'animalType': tag, 'lives': 7};
      expect(Animal.fromJson(json).toJson(), json);
      expect(AnimalCat.fromJson(json).toJson(), json);
    }
  });

  test('implicit mapping preserves case', () {
    final json = {'animalType': 'Dog', 'name': 'Rex'};
    expect(Animal.fromJson(json), const Animal.dog(name: 'Rex'));
    expect(const Animal.dog(name: 'Rex').toJson(), json);
  });

  test('missing, unknown and null tags fail decoding', () {
    for (final json in <Map<String, dynamic>>[
      {},
      {'animalType': 'dog'},
      {'animalType': null},
    ]) {
      expect(
        () => Animal.fromJson(json),
        throwsA(isA<CheckedFromJsonException>()),
      );
    }
  });

  test('explicit additionalProperties keeps arbitrary JSON on the parent', () {
    final json = {'animalType': 'Dog', 'name': 'Rex', 'trace': 1};
    final animal = OpenAnimal.fromJson(json);
    expect(animal.additionalProperties['trace'], 1);
    expect(animal.toJson(), json);
  });
}
