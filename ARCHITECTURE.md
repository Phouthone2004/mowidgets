# Architecture

## Goals

- A single package can be consumed locally, from a pinned Git tag, or from
  pub.dev without changing Dart imports.
- Maintainers and coding agents can locate a component without reading a
  monolithic source file.
- The public API remains independent of any consuming product.

## Layers

```text
lib/
  mowidgets.dart       Public compatibility entrypoint
  src/
    foundation/        Color and theme primitives
    widgets/           Components and composed patterns
      chat/            Chat implementation slices
      charts/          Chart implementation slices
      transaction_editor/
```

Dependencies point inward:

```text
composed pattern -> component -> foundation
```

Foundation must not import widgets. Components must not import product models,
state-management packages, repositories, backend SDKs, or application copy.

## File boundaries

- Normal target: 100–300 lines.
- More than 500 lines is a warning and requires a clear cohesive reason.
- More than 800 lines fails the architecture check.
- A file owns one public component or one tightly related component family.
- Models, stateful orchestration, rendering, and pickers are separate slices
  when they can be understood independently.
- `part` files are allowed only inside a cohesive pattern library where private
  implementation is shared. They must be named by responsibility, not by size.
- Consumer code must never import `lib/src`.

## Public API

`lib/mowidgets.dart` is the stable compatibility entrypoint. Moving an
implementation file does not require a breaking release. Removing or changing
a public declaration does.

See [PUBLIC_API.md](PUBLIC_API.md) for versioning rules.
