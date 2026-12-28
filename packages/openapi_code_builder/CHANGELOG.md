## Unreleased

* OpenAPI 3.1 documents generate, with open_api_forked from master
  (`deps/open-api-dart`, after 4.0.0-dev.1):
  * `type: [X, 'null']` makes a field nullable, like `nullable: true`.
  * `anyOf`/`oneOf` of a schema and `type: 'null'`, the way 3.1 tools
    write a nullable reference, generate as that schema made nullable.
    Before, such a property became an empty class.
    This also works for a component schema that is such a union. The
    union's `default`, `deprecated`, `readOnly` and `writeOnly` are kept,
    and its `description` unless the member is a `$ref`. Keywords next to
    a `$ref` to such a union component are dropped.
  * A `type` array with several non-null types generates as `Object`, for
    properties and json bodies. Parameters with several types throw an
    `UnsupportedError`.
  * Path items from `components/pathItems` that a path `$ref`s generate;
    webhooks are ignored.
* **Breaking for generated models** — a discriminated `oneOf` of plain
  objects now generates a sealed Freezed union. Use its named factories
  in place of the old empty constructor. Each string tag has its own
  variant, including mapping aliases. Missing or unknown tags fail decoding.
  Generation reports conflicting tags, single-member unions and unsupported
  composition. Parents with additional property storage keep their map model.
  See [supported schemas and migration examples](README.md#discriminated-oneof-models).
* A required nullable field now accepts explicit JSON null while still
  requiring the key. Inline property types avoid names reserved by components.
* A path item that is a `$ref` now generates its operations (before, it
  generated none).
* Example `openapi31.openapi.yaml` with a json round-trip test.

## 2.0.0-dev.1

* Requires open_api_forked 4.0.0-dev.1 and openapi_base 2.1.1. The major
  version bump also covers the breaking changes to generated code in the
  1.8.2-dev prereleases.
* Fix crash on specs without a `components` section.
* Fix multi-line parameter descriptions breaking the generated doc comment.
* Specs with callbacks generate now (callbacks themselves are ignored).
* The move to open_api_forked 4 leaves generated code unchanged for the
  golden specs. Uses `APIDocument.operations` and the spec default
  `effectiveExplode` (the generator does not use `explode` yet, so output
  is unchanged).
* `x-` extension keys under `paths` no longer generate bogus operations.
* An `allOf` member without `properties` no longer crashes the generator.
* Merging `allOf` no longer adds the base classes' `required` fields to the
  parsed schema itself (only matters if you reuse the `APIDocument`).

## 1.8.2-dev.8

* Requires openapi_base 2.1.0.
* Decode and encode json bodies which are not objects by their schema:
  arrays of primitives, enums, date-times, objects and nested arrays, and
  `nullable` values, for responses, request bodies and
  `additionalProperties`.
* **Breaking**: list and primitive json responses implement
  `OpenApiResponseBodyJsonValue` with a `bodyJsonValue` instead of
  `OpenApiResponseBodyJson` with an always empty `bodyJson`. The server now
  sends the actual body instead of `{}`.
* **Breaking**: `nullable` json bodies, array items and
  `additionalProperties` get nullable types, e.g. `List<int?>` or
  `Map<String, int?>`.
* **Breaking**: when several status codes of one operation have an inline
  enum response body, only the first keeps the name `<Operation>ResponseBody`.
  The others get their own enum named with the status code, e.g.
  `<Operation>ResponseBody404`, instead of reusing the first one, which lost
  their values.
* Server request bodies which are arrays of objects are decoded instead of
  cast, which always failed.
* `toJson()` encodes enum and date-time `additionalProperties`, which
  `json.encode` could not handle.
* `number` `additionalProperties` are decoded as `num` instead of `double`,
  which failed for integer json values.
* `format: binary` in a json body, and an array without `items`, fail
  generation with a clear error. Use `format: byte`, or a binary content
  type. Bodies of other content types, e.g. `image/png`, are not affected.

## 1.8.2-dev.7

* Decode `number`, `integer` and `boolean` response bodies in the generated
  client instead of treating them as objects.

## 1.8.2-dev.6

* Encode request bodies which are arrays of enums with their json values.
  `json.encode` cannot handle enums, so sending such a body threw
  `Converting object to an encodable object failed`.

## 1.8.2-dev.5

* Generate valid dart identifiers for enum values which are dart keywords
  (e.g. the country codes `IN`, `IS`, `DO`), start with a digit, or would
  collide with an implicit enum member. Those get a `$` appended/prepended.

## 1.8.2-dev.4

* `requireSuccess()` throws `OpenApiRequireSuccessException` (a `StateError`
  carrying the actual response) instead of a plain `StateError`.

## 1.8.2-dev.3

* Add dartdoc (summary/description) from the openapi operation to generated riverpod providers.

## 1.8.2-dev.2

* Fix enum serializing.

## 1.8.2-dev.1

* Use freezed to generate classes.

## 1.8.1+1

* Fix string array query parameters.

## 1.8.1

* Improve array query parameter support. (Support for Enums/UUIDs in arrays).

## 1.8.0

* Enum constant values now enforce snake case. (possible incompatibility)

## 1.7.0+2

* Use latest language version for formatter.

## 1.7.0+1

* Make `@freezed` classes `sealed`.

## 1.7.0

* Dart 3.8
* Upgrade `source_gen` (3.x), `build` (3.x), etc.
* Don't break on multi-line descriptions/docs.

## 1.6.0+2

* Add ignore `annotate_overrides`.

## 1.6.0+1

* Support for restricted `additionalProperties`
* Support for json responses of type String (instead of Object/Array).

## 1.5.0

* Support for recursive schemas. (A class referencing itself).

## 1.4.0

* Make constructors for generated classes `const`.

## 1.3.3

* Support for `application/json` requests with primitive body types.

## 1.3.2+1

* Upgrade `openapi_base` dependency.

## 1.3.2

* Support `additionalProperties` for inherited models/schemas.

## 1.3.1

* use import `riverpod/riverpod.dart` instead of `hooks_riverpod`

## 1.3.0

* Update SDK Constraint to `>= 3.2.0 <4.0.0`
* add `onElse` to `map` functions and allow a return value.
* Make base Response classes `sealed`.

## 1.2.0

* Support `DateTime` format for parameters.

## 1.1.4+4

* Add option to ignore security schemes.

## 1.1.4+1

* Client: generate riverpod `.autoDispose` providers.

## 1.1.4

* Client Only: Add support for array response types.

## 1.1.3+2

* Don't include optional non-nullable json properties when null.

## 1.1.3+1

* support encoding of optional uuid parameters.
* Added option to generate `StreamProvider` for integration with riverpod. (TODO: add documentation)

## 1.1.2+1

* Fix optional enum conversion.

## 1.1.2

* Support for enums outside of arrays
* Support for number type.

## 1.1.1+1

* Upgrade dependencies, fix analysis warnings.

## 1.1.1

* Improve handling of enum components.

## 1.1.0

* Migrate to null safety.

## 1.0.1

* Support for binary request body.
* Updated dependencies.

## 1.0.0

* Cleanup post-nnbd: Removed many forced null unwraps.

## 0.1.4+2

* Upgrade dependencies, fixed warnings.

## 0.1.4+1

* Add support for `uuid` format.

## 0.1.2

- Support for freeform `additionalProperties`

## 0.1.1

- Better URL handling
- Improve response object.

## 0.1.0

- Initial version

