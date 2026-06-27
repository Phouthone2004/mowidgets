# Contributing

## Before coding

1. Search the component catalog and existing public API.
2. Decide whether the change is a foundation, component, or composed pattern.
3. Keep product-specific state and business rules in the consuming app.
4. Add or update tests that describe the existing behavior before refactoring.

## Adding a component

- Use the `Mo` prefix for public declarations.
- Accept values and callbacks; do not fetch application data.
- Use theme tokens instead of product-local colors.
- Add the public export to `lib/mowidgets.dart`.
- Add the component to `COMPONENT_CATALOG.md`.
- Add focused widget tests in a matching test directory.
- Document accessibility behavior and non-obvious constraints.

## Compatibility

Do not change an existing constructor or declaration during a structural
refactor. For an intentional API change:

1. Add the replacement.
2. Deprecate the old API with migration guidance.
3. Record it in `CHANGELOG.md`.
4. Remove it only in the next major version.

## Required checks

```shell
dart format --output=none --set-exit-if-changed lib test tool
dart run tool/check_architecture.dart
flutter analyze
flutter test
```
