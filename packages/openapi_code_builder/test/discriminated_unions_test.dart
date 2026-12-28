import 'package:openapi_code_builder/openapi_code_builder.dart';
import 'package:test/test.dart';

String _generate(String schemas) {
  final api = OpenApiCodeBuilderUtils.loadApiFromYaml('''
openapi: 3.1.0
info: {title: Test, version: 1.0.0}
paths: {}
components:
  schemas:
$schemas
''');
  final library = OpenApiLibraryGenerator(
    api,
    baseName: 'TestApi',
    partFileName: 'test.g.dart',
    freezedPartFileName: 'test.freezed.dart',
    useNullSafetySyntax: true,
  ).generate();
  return OpenApiCodeBuilderUtils.formatLibrary(
    library,
    useNullSafetySyntax: true,
  );
}

const _members = '''
    PetCat:
      type: object
      required: [kind, name]
      properties:
        kind: {type: string}
        name: {type: string}
    PetDog:
      type: object
      required: [kind, name]
      properties:
        kind: {type: string, const: dog}
        name: {type: string}
''';

const _union = r'''
    Pet:
      oneOf:
        - $ref: '#/components/schemas/PetCat'
        - $ref: '#/components/schemas/PetDog'
      discriminator:
        propertyName: kind
''';

Matcher _unsupported(String reason) => throwsA(
  isA<UnsupportedError>().having(
    (e) => e.message,
    'message',
    allOf(contains('Pet'), contains(reason)),
  ),
);

void main() {
  test('redirects avoid component names in either declaration order', () {
    const pet = '$_union        mapping: {cat: PetCat}\n';
    for (final schemas in [pet + _members, _members + pet]) {
      final code = _generate(schemas);
      expect(code, contains('= PetCat2;'));
      expect(code, contains('= PetDog2;'));
      expect(code, contains("@FreezedUnionValue('dog')"));
    }
  });

  test('inline variant helpers never replace component models', () {
    const component = '''
    PetCatDetails:
      type: object
      properties: {unrelated: {type: string}}
''';
    const pet = '''
    Pet:
      discriminator: {propertyName: kind}
      oneOf:
        - properties:
            kind: {type: string, const: cat}
            details:
              type: object
              properties: {lives: {type: integer}}
        - properties: {kind: {type: string, const: dog}}
''';
    for (final schemas in [pet + component, component + pet]) {
      final code = _generate(schemas);
      expect(code, contains('PetCatDetails2? details'));
      expect(code, contains('int? lives'));
      expect(code, contains('String? unrelated'));
    }
  });

  test('inline helpers avoid names already allocated to siblings', () {
    const details = '''
            details:
              type: object
              properties: {lives: {type: integer}}
''';
    const details2 = '''
            details2:
              type: object
              properties: {color: {type: string}}
''';
    for (final fields in [details + details2, details2 + details]) {
      final code = _generate('''
    PetCatDetails:
      type: object
      properties: {unrelated: {type: string}}
    Pet:
      discriminator: {propertyName: kind}
      oneOf:
        - properties:
            kind: {type: string, const: cat}
$fields
        - properties: {kind: {type: string, const: dog}}
''');
      expect(code, contains('int? lives'));
      expect(code, contains('String? color'));
      final types = RegExp(
        r'(PetCatDetails\d+)\? details2?\b',
      ).allMatches(code).map((match) => match[1]).toSet();
      expect(types, hasLength(2));
    }
  });

  test('a required nullable member accepts an explicit null', () {
    final code = _generate('''
    Pet:
      discriminator: {propertyName: kind}
      oneOf:
        - required: [kind, message]
          properties:
            kind: {type: string, const: cat}
            message: {type: [string, 'null']}
        - properties: {kind: {type: string, const: dog}}
''');
    expect(code, contains('required String? message'));
  });

  test('aliases generate a factory per tag in stable order', () {
    String generate(String mapping) =>
        _generate('$_members$_union        mapping: {$mapping}\n');
    final code = generate('cat: PetCat, kitten: PetCat');
    expect(code, contains("@FreezedUnionValue('kitten')"));
    expect(code, generate('kitten: PetCat, cat: PetCat'));
  });

  test('a discriminator declared on the parent keeps inline member fields', () {
    final code = _generate('''
    Pet:
      required: [kind]
      properties: {kind: {type: string}}
      discriminator: {propertyName: kind}
      oneOf:
        - type: object
          properties:
            kind: {type: string, const: kitten}
            lives: {type: integer}
        - type: object
          properties:
            kind: {type: string, enum: [puppy]}
            bark: {type: boolean}
''');
    expect(code, contains("@FreezedUnionValue('kitten')"));
    expect(code, contains('int? lives'));
    expect(code, contains('bool? bark'));
  });

  test('a single factory would omit the discriminator on the wire', () {
    expect(
      () => _generate(
        _members +
            r'''
    Pet:
      oneOf:
        - $ref: '#/components/schemas/PetDog'
      discriminator: {propertyName: kind}
''',
      ),
      _unsupported('at least two'),
    );
  });

  test('a union used as an allOf base cannot implement Freezed getters', () {
    const derived = r'''
    Derived:
      allOf:
        - $ref: '#/components/schemas/Pet'
        - type: object
          properties: {id: {type: integer}}
''';
    for (final schemas in [_union + derived, derived + _union]) {
      expect(() => _generate(_members + schemas), _unsupported('allOf'));
    }
  });

  test('extra properties on the parent keep their existing storage', () {
    for (final policy in ['true', '{type: integer}']) {
      final code = _generate(
        '$_members$_union      additionalProperties: $policy\n',
      );
      expect(code, contains('get additionalProperties'));
      expect(code, isNot(contains('@Freezed(')));
    }
  });

  test('a mapping must reference a local member of the union', () {
    expect(
      () => _generate(
        '$_members$_union        mapping: {cat: "other.yaml#/components/schemas/PetCat"}\n',
      ),
      _unsupported('other.yaml'),
    );
  });

  test('unsupported shared fields are diagnosed instead of discarded', () {
    expect(
      () =>
          _generate('$_members$_union      properties: {id: {type: string}}\n'),
      _unsupported('shared fields'),
    );
  });

  test('a conflicting mapping cannot override a fixed value', () {
    expect(
      () => _generate('$_members$_union        mapping: {hound: PetDog}\n'),
      _unsupported('hound'),
    );
  });

  test('duplicate discriminator values fail generation', () {
    expect(
      () => _generate('$_members$_union        mapping: {dog: PetCat}\n'),
      _unsupported('dog'),
    );
  });

  test('an unmapped inline member needs a fixed discriminator', () {
    expect(
      () => _generate('''
    Pet:
      discriminator: {propertyName: kind}
      oneOf:
        - properties: {kind: {type: string}}
        - properties: {kind: {type: string, const: dog}}
'''),
      _unsupported('kind'),
    );
  });
}
