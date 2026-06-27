# Agent routing

Read only the smallest relevant area first:

| Task | Start here |
|---|---|
| Theme or colors | `lib/src/foundation/` |
| Buttons | `lib/src/widgets/mo_buttons.dart` |
| Inputs or search | `lib/src/widgets/mo_text_field.dart`, `mo_inputs.dart`, `mo_special_inputs.dart` |
| Chat scaffold | `lib/src/widgets/chat/chat_scaffold.dart` |
| Chat message | `lib/src/widgets/chat/chat_message.dart` |
| Chat composer | `lib/src/widgets/chat/chat_composer.dart` |
| Transaction preview | `lib/src/widgets/chat/transaction_preview_card.dart` |
| Transaction editor dialog | `lib/src/widgets/transaction_editor/transaction_editor_dialog.dart` |
| Transaction icon picker | `lib/src/widgets/transaction_editor/transaction_icon_picker.dart` |
| Charts | `lib/src/widgets/charts/` |
| Public exports | `lib/mowidgets.dart` |

Rules:

- Do not introduce product models, backend SDKs, repositories, providers, or
  product copy.
- Preserve public declarations during structural refactors.
- Never make a consumer import `lib/src`.
- Update tests, component catalog, changelog, and public exports as applicable.
- Run the architecture check, analyzer, and tests before finishing.
