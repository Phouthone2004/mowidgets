# MoWidgets

MoWidgets is the shared Flutter UI package for applications that use the same
design language. It contains product-agnostic foundations, components, and
composed UI patterns. Business logic, backend clients, and application state do
not belong in this package.

## Install

Pin a released Git tag:

```yaml
dependencies:
  mowidgets:
    git:
      url: https://github.com/Phouthone2004/mowidgets.git
      ref: v1.0.0
```

For local development:

```yaml
dependencies:
  mowidgets:
    path: ../mowidgets
```

Use only public entrypoints:

```dart
import 'package:mowidgets/mowidgets.dart';
```

Do not import files below `lib/src`.

## Development

```shell
flutter pub get
dart run tool/check_architecture.dart
flutter analyze
flutter test
```

Read [ARCHITECTURE.md](ARCHITECTURE.md) before changing package structure and
[CONTRIBUTING.md](CONTRIBUTING.md) before adding a component.
