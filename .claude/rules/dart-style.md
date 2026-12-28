---
paths:
  - "**/*.dart"
---

# Dart and Flutter style

- Give functions and methods explicit return types. Prefer inferred `final`
  locals, single quotes and initializing formals. Use records for small
  multi-value returns when the package's language version permits them.
- Model closed alternatives with enums or sealed types. Prefer exhaustive
  switches and pattern matching. When adding a case, also search for equality
  checks, inequality checks and catch-all branches that could silently skip it.
- Put every control body in braces on its own lines. In collections, use a
  spread block for each `if` and `for`, even for one element. For example,
  `if (hasBody) ...[body],` or `for (final key in keys) ...{key: value},`.
  Check collections during review because the control-flow lints miss them.
- Keep `dynamic` at serialization boundaries. Narrow unknown values with type
  checks or patterns before calling methods on them. Use `Object?` for arbitrary
  JSON values when the public contract allows it.
- Await futures or mark intentional background work with `unawaited` and handle
  errors. Dispose owned controllers and subscriptions. In Flutter, check
  `mounted` after asynchronous gaps before accessing widget state or context.
- Format changed handwritten Dart with `dart format`. Let the generator format
  its own output. Keep unrelated reformatting out of behavior changes.
