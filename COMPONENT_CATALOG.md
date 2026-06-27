# Component catalog

| Area | Public API | Implementation |
|---|---|---|
| Theme | `MoTheme`, `MoThemeColors`, `MoColors` | `lib/src/foundation/` |
| Buttons | `MoPrimaryButton`, `MoSecondaryButton`, `MoActionButton`, `MoIconButton` | `lib/src/widgets/mo_buttons.dart` |
| Inputs | `MoTextField`, `MoSearchBar`, selection inputs | `lib/src/widgets/mo_*inputs.dart` |
| Overlays | `MoDialogs`, sheets, snackbar, toast | `lib/src/utils/`, `lib/src/widgets/mo_*sheet.dart` |
| Chat | `MoChatScaffold`, `MoChatMessageBubble`, `MoChatComposer` | `lib/src/widgets/chat/` |
| Transaction preview | `MoTransactionPreviewCard` | `lib/src/widgets/chat/transaction_preview_card.dart` |
| Transaction editor | `MoTransactionEditorDialog` and editor models | `lib/src/widgets/transaction_editor/` |
| Charts | line, bar, pie, and breakdown widgets | `lib/src/widgets/charts/` |
| Navigation | bottom navigation and transitions | `lib/src/widgets/mo_navigation.dart` |
| Feedback | loading, empty, status, hint widgets | `lib/src/widgets/mo_loading.dart`, `mo_empty_state.dart`, `mo_status.dart`, `mo_hints.dart` |

Public consumers import `package:mowidgets/mowidgets.dart`, not implementation
paths listed in the final column.
