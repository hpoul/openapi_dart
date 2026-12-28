# Dart OpenAPI generator

This repository generates Dart models, clients and server stubs from OpenAPI
documents. Start with the [builder README](packages/openapi_code_builder/README.md)
for the public workflow. All package paths below are under `packages/`.

| Package | Responsibility |
| --- | --- |
| `openapi_base` | Runtime used by generated clients and servers |
| `openapi_code_builder` | Generator, build_runner integration and CLI |
| `openapi_code_builder/example` | Consumer that compiles and exercises generated code |
| `openapi_generator_flutter` | Web playground that runs the generator in the browser |

Read the relevant rules before editing or reviewing a change.

- [Dart and Flutter style](.claude/rules/dart-style.md) for handwritten Dart.
- [Code generation](.claude/rules/code-generation.md) for the builder, runtime,
  OpenAPI fixtures and generated APIs.
- [Testing](.claude/rules/testing.md) for behavior changes, tests and verification.

Write documentation, comments and diagnostics in American English. Preserve
spelling from input specs, including wire keys and user-supplied descriptions.

## Set up a fresh checkout

1. From the repository root, run `git submodule update --init deps/open-api-dart`.
2. In `packages/openapi_code_builder/pubspec_overrides.yaml`, use the local
   dependencies from the [CI workflow](.github/workflows/ci.yaml). The file is
   ignored. Check any existing overrides before changing them.

   ```yaml
   dependency_overrides:
     openapi_base:
       path: ../openapi_base
     open_api_forked:
       path: ../../deps/open-api-dart
   ```

3. Run `dart pub get --enforce-lockfile` in each affected Dart package and
   `flutter pub get` in the playground when working on it. The example and
   playground already declare their local overrides.

Keep the SDK requirements of the runtime, builder and consumer independent.
Check the relevant pubspecs and CI toolchain before using newer syntax or
upgrading generators. A runtime change can require regenerating and testing
the example even when the builder source is unchanged.
