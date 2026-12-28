---
paths:
  - "**/test/**"
  - "**/*_test.dart"
  - ".github/workflows/**"
---

# Testing and verification

Start with the smallest regression test that fails for the original reason.
Run it by file or with `--name`, then run the affected package suites. Make
skips explicit and explain what would enable the test.

## Generator changes

1. In `packages/openapi_code_builder`, add a small spec in `test/golden/specs`
   for source comparisons or `example/lib/src/api` for executable examples.
   The golden test discovers both. Use the `.openapi.yaml` suffix in the example.
2. Run `dart test test/golden_test.dart`. For intentional output changes, run
   `UPDATE_GOLDENS=1 dart test test/golden_test.dart`, review the diff including
   deletions, then run `dart test` with the update flag unset.
3. In `packages/openapi_code_builder/example`, run
   `dart run build_runner build --delete-conflicting-outputs` and `dart test`.
   Check `git status --short` for new files as well as reviewing the diff.
4. For serialization changes, assert the actual JSON and the decoded Dart
   value. A generated client and server can agree on the same mistake. See
   [json_values_test.dart](../../packages/openapi_code_builder/example/test/json_values_test.dart).
   Include a negative case, such as an unknown discriminator or malformed body.

## Package checks

Resolve dependencies first. Run `dart analyze --fatal-infos` in each affected
Dart package, including the example when its inputs change. Check formatting
on handwritten sources only. The [CI workflow](../../.github/workflows/ci.yaml)
lists the exact paths and pinned SDK.

For playground changes, run `flutter analyze --fatal-infos` and exercise the
edited flow. Test valid input followed by invalid input so stale output cannot
pass as fresh. The [Pages workflow](../../.github/workflows/flutter-gh-pages.yaml)
checks the web build. A successful build alone says nothing about widget behavior.
