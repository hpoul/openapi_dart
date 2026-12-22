import 'package:open_api_forked/v3.dart';

/// A `oneOf` of object schemas with a `discriminator`:
///
/// ```yaml
/// oneOf:
///   - type: object
///     properties:
///       code: {type: string, enum: [name-in-use]}
///       arguments: {$ref: '#/components/schemas/Pet'}
///   - $ref: '#/components/schemas/PetReserved'
/// discriminator:
///   propertyName: code
///   mapping:
///     pet-reserved: '#/components/schemas/PetReserved'
/// ```
///
/// A member's value of the property is its single string `enum` value, or
/// for a `$ref` member without one, its key in `mapping`, or else the name
/// of the referenced schema.
final class DiscriminatedUnion {
  DiscriminatedUnion._(this.propertyName, this.variants);

  final String propertyName;

  /// The members by their value of [propertyName], in the order of `oneOf`.
  final Map<String, APISchemaObject> variants;

  /// Null if [schema] is not such a union: it has no `discriminator`, or a
  /// member is not a plain object.
  ///
  /// Throws if a member has no value of the property, or two have the same.
  /// [name] is only used in that error.
  static DiscriminatedUnion? of(String name, APISchemaObject schema) {
    final members = schema.oneOf;
    final discriminator = schema.discriminator;
    final propertyName = discriminator?.propertyName;
    if (discriminator == null ||
        propertyName == null ||
        members.isEmpty ||
        schema.anyOf.isNotEmpty ||
        schema.allOf.isNotEmpty ||
        schema.properties.isNotEmpty ||
        !members.every(_isPlainObject)) {
      return null;
    }
    final variants = <String, APISchemaObject>{};
    for (final (index, member) in members.indexed) {
      final value =
          _constValue(member, propertyName) ??
          _mappedValue(discriminator, member);
      if (value == null) {
        throw UnsupportedError(
          '$name: oneOf member $index has no value for the discriminator '
          '`$propertyName`. An inline member needs a string `enum` with a '
          'single value for it.',
        );
      }
      if (variants.containsKey(value)) {
        throw UnsupportedError(
          '$name: several oneOf members have the value `$value` for the '
          'discriminator `$propertyName`.',
        );
      }
      variants[value] = member;
    }
    return DiscriminatedUnion._(propertyName, variants);
  }

  static bool _isPlainObject(APISchemaObject schema) =>
      schema.types.length <= 1 &&
      (schema.type ?? APIType.object) == APIType.object &&
      schema.properties.isNotEmpty &&
      schema.allOf.isEmpty &&
      schema.anyOf.isEmpty &&
      schema.oneOf.isEmpty &&
      schema.additionalPropertySchema == null &&
      schema.additionalPropertyPolicy !=
          APISchemaAdditionalPropertyPolicy.freeForm;

  static String? _constValue(APISchemaObject member, String propertyName) {
    final values = member.properties[propertyName]?.enumerated;
    if (values != null && values.length == 1) {
      final Object? value = values.single;
      return value is String ? value : null;
    }
    return null;
  }

  /// The discriminator value of a `$ref` [member]: its key in `mapping`, or
  /// the name of the referenced schema.
  static String? _mappedValue(
    APIDiscriminator discriminator,
    APISchemaObject member,
  ) {
    final segments = member.referenceURI?.pathSegments;
    if (segments == null || segments.isEmpty) {
      return null;
    }
    final name = segments.last;
    for (final MapEntry(:key, :value) in discriminator.mapping.entries) {
      if (value == name || value.endsWith('/$name')) {
        return key;
      }
    }
    return name;
  }
}
