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
/// Each wire value gets a factory so aliases survive a JSON round trip.
final class DiscriminatedUnion {
  DiscriminatedUnion._(this.propertyName, this.variants);

  final String propertyName;

  /// The members by their value of [propertyName], in the order of `oneOf`.
  final Map<String, APISchemaObject> variants;

  /// Keep the ordinary map model for a parent with additional properties.
  /// Its storage and JSON codec would otherwise disappear in a Freezed union.
  static DiscriminatedUnion? of(String name, APISchemaObject schema) {
    final members = schema.oneOf;
    final discriminator = schema.discriminator;
    if (discriminator == null || members.isEmpty || _hasExtras(schema)) {
      return null;
    }
    final propertyName = discriminator.propertyName;
    if (propertyName == null || propertyName.isEmpty) {
      throw UnsupportedError('$name: missing discriminator propertyName.');
    }
    if (members.length < 2) {
      throw UnsupportedError(
        '$name: a Freezed union needs at least two oneOf members.',
      );
    }
    if (schema.anyOf.isNotEmpty ||
        schema.allOf.isNotEmpty ||
        schema.properties.keys.any((key) => key != propertyName) ||
        schema.required.any((key) => key != propertyName)) {
      throw UnsupportedError(
        '$name: oneOf cannot be combined with shared fields, anyOf or allOf.',
      );
    }

    // Resolve only exact component names and local references. An arbitrary
    // URI with the same last segment may refer to a different schema.
    final mappings = <String, List<String>>{};
    for (final MapEntry(:key, :value) in discriminator.mapping.entries) {
      const prefix = '#/components/schemas/';
      final target = value.startsWith(prefix)
          ? value.substring(prefix.length)
          : value;
      (mappings[target] ??= []).add(key);
    }
    final variants = <String, APISchemaObject>{};
    for (final (index, member) in members.indexed) {
      final context =
          '$name: oneOf member $index, discriminator `$propertyName`';
      if (!_isPlainObject(member)) {
        throw UnsupportedError(
          '$context requires a plain object without composition or additional properties.',
        );
      }
      final component = member.referenceURI?.pathSegments.lastOrNull;
      final tags = mappings.remove(component) ?? [];
      final field = member.properties[propertyName];
      final fixed = field?.constValue ?? field?.enumerated?.singleOrNull;
      if (tags.isEmpty) {
        if (fixed is String) {
          tags.add(fixed);
        } else if (component != null) {
          tags.add(component);
        } else {
          throw UnsupportedError(
            '$context requires a string const or single-value enum.',
          );
        }
      }
      tags.sort();
      for (final tag in tags) {
        _checkTag(context, tag, field);
        _checkTag(context, tag, schema.properties[propertyName]);
        if (variants.containsKey(tag)) {
          throw UnsupportedError('$context duplicates value `$tag`.');
        }
        variants[tag] = member;
      }
    }
    if (mappings.isNotEmpty) {
      throw UnsupportedError(
        '$name: discriminator mapping targets outside oneOf: ${mappings.keys.join(', ')}.',
      );
    }
    return DiscriminatedUnion._(propertyName, variants);
  }

  static bool _hasExtras(APISchemaObject schema) =>
      schema.additionalPropertySchema != null ||
      schema.additionalPropertyPolicy ==
          APISchemaAdditionalPropertyPolicy.freeForm;

  static bool _isPlainObject(APISchemaObject schema) =>
      schema.types.length <= 1 &&
      (schema.type ?? APIType.object) == APIType.object &&
      schema.properties.isNotEmpty &&
      schema.allOf.isEmpty &&
      schema.anyOf.isEmpty &&
      schema.oneOf.isEmpty &&
      !_hasExtras(schema);

  static void _checkTag(String context, String tag, APISchemaObject? field) {
    if (field == null) {
      return;
    }
    if ((field.types.isNotEmpty && !field.types.contains(APIType.string)) ||
        (field.constValue != null && field.constValue != tag) ||
        field.enumerated?.contains(tag) == false) {
      throw UnsupportedError('$context cannot have the string value `$tag`.');
    }
  }
}
