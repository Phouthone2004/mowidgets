# Public API and releases

Only libraries directly below `lib/` are public. Paths below `lib/src/` are
implementation details and may move without notice.

MoWidgets follows Semantic Versioning:

- Patch: compatible fixes and internal refactors.
- Minor: compatible additions and optional parameters.
- Major: removals or incompatible declaration/behavior changes.

Consumers should pin a release tag such as `v1.2.0`; they should not depend on
`main`. Every release updates `CHANGELOG.md`, passes CI, and has a matching Git
tag and package version.
