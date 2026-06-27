# Testing

- Foundation: unit tests for token and theme invariants.
- Components: widget tests for rendering, interaction, semantics, and edge
  constraints.
- Composed patterns: focused tests per responsibility slice.
- Visual changes: golden tests at supported viewport sizes before release.
- Public API: at least one test imports only `package:mowidgets/mowidgets.dart`.

Refactors must first preserve existing behavior. Behavior changes should be
separate commits with explicit tests and changelog entries.
