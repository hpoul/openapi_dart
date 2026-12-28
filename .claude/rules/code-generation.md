---
paths:
  - "packages/openapi_code_builder/**"
  - "packages/openapi_base/**"
  - "**/*.openapi.yaml"
---

# Code generation

Treat emitted Dart as a public API. Review changes to names, constructors,
required parameters, nullability and return types alongside the wire format.
Document intentional breaking changes in the affected package's changelog.

- Keep names deterministic. Check for collisions after Dart identifier
  normalization, including helper classes and referenced components. Adding an
  unrelated schema should leave existing public names stable.
- Preserve wire names, discriminator values and enum values independently of
  Dart spelling. Test missing keys and explicit nulls separately when they
  have different meanings.
- When a schema cannot be represented without losing data, report the operation
  or schema and the unsupported feature. Cover the failure in a test. Treat
  changes to existing fallback behavior as compatibility decisions.
- Edit the generator or input spec. Regenerate and commit the affected
  `.openapi.dart`, `.freezed.dart`, `.g.dart` and golden outputs together.
  Never patch generated files by hand.
- Check emitted syntax against the consumer's language version. The builder
  can run on a newer SDK than the code it emits can assume.

Follow the [testing workflow](testing.md) for regeneration and verification.
