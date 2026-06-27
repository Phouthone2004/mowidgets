# MoWidgets UI System

## Purpose

MoWidgets is the user's reusable Flutter UI package. It exists so multiple apps
can share the same brand, components, interaction patterns, and already-fixed UI
bugs instead of regenerating one-off widgets in every project.

## Source Of Truth

- The portable package for new projects is `D:\mowidgets`.
- This repository also contains a synced package copy at `packages/mowidgets`.
- Always check the app's `pubspec.yaml` before editing to see which path the app
  actually builds from.
- If a project uses a vendored copy such as `packages/mowidgets`, keep that copy
  and `D:\mowidgets` in sync before finishing the task.

## Linking The Package

For a new project located beside `D:\mowidgets`, prefer a relative path:

```yaml
dependencies:
  mowidgets:
    path: ../mowidgets
```

If the app vendors the package inside the repo, use that path instead:

```yaml
dependencies:
  mowidgets:
    path: packages/mowidgets
```

Import it from Dart with:

```dart
import 'package:mowidgets/mowidgets.dart';
```

## Component Inventory

Before building custom UI, check MoWidgets first. The package exports:

- Theme and foundations: `MoTheme`, `MoThemeColors`, `MoColors`.
- Text: `MoText`, `MoAutoFitText`, `MoAnimatedNumberText`.
- Buttons: `MoPrimaryButton`, `MoSecondaryButton`, `MoActionButton`,
  `MoIconButton`, `MoFloatingActionButton`.
- Layout: `AppContainer`, `MoCard`, `MoDivider`, `AppTopBar`, `MoDrawer`.
- Sheets and overlays: `MoBottomSheetFrame`, `MoTopSheet`,
  `MoSheetDragHandle`, `MoSnackbar`, `MoToast`, `MoDialogs`.
- Inputs: `MoTextField`, `MoSearchBar`, `MoOtpInput`, `MoCheckbox`,
  `MoRadio`, `MoSwitch`, `MoDropdown`.
- Navigation: `MoBottomNavigationBar`, `MoBottomNavigationBarItem`,
  `MoHorizontalPageTransitionsBuilder`.
- Status and feedback: `MoEmptyState`, `MoCircularProgress`, `MoShimmer`,
  `MoChip`, `MoBadge`, `MoTooltip`, `MoExpansionTile`.
- Data visualization: `MoLineChart`, `MoBarChart`, `MoDoubleBarChart`,
  `MoPieChart`, `MoBreakdownProgressTile`.
- Chat and AI surfaces: `MoChatScaffold`, `MoChatMessageBubble`,
  `MoChatComposer`, `MoTransactionPreviewCard`.
- Interaction helpers: `MoSlidableTile`, `MoStepper`, `MoCalendar`,
  `MoStaggeredEntrance`, `MoBouncer`, `MoRingingIcon`.
- Domain-specific reusable UI currently available: `MoTransactionTile`,
  `MoTransactionEditorDialog`.

## Design Rules

- Do not hardcode app colors when a MoWidgets token exists.
- Do not duplicate reusable visual logic in app feature code.
- Use `Theme.of(context).extension<MoThemeColors>()!` for theme colors.
- If a component is missing but reusable across apps, add it to MoWidgets with a
  `Mo...` name and export it from `lib/mowidgets.dart`.
- If a component is truly project-specific, keep it in that project's feature
  folder and do not move it into MoWidgets.

## Completion Rule

A UI task that changes reusable components is not complete until:

- the active package path used by the current app is updated;
- `D:\mowidgets` is updated when the change should be shared with future apps;
- the package export file includes any new public component;
- the app imports from `package:mowidgets/mowidgets.dart` instead of reaching
  into `lib/src`.
