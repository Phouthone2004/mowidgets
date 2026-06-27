part of '../mo_transaction_editor.dart';

class _EditablePreviewCard extends StatelessWidget {
  final String iconKey;
  final String kind;
  final List<MoTransactionIconOption> iconOptions;
  final ValueChanged<String> onIconChanged;
  final TextEditingController titleController;
  final TextEditingController noteController;
  final TextEditingController categoryController;
  final TextEditingController amountController;
  final TextEditingController currencyController;
  final TextEditingController timeController;
  final List<String> currencyCodes;
  final String chooseIconTitle;
  final String editIconTooltip;
  final String editCurrencyTooltip;
  final String nameHint;
  final String noteHint;
  final String categoryHint;
  final String timeHint;
  final String amountHint;

  const _EditablePreviewCard({
    required this.iconKey,
    required this.kind,
    required this.iconOptions,
    required this.onIconChanged,
    required this.titleController,
    required this.noteController,
    required this.categoryController,
    required this.amountController,
    required this.currencyController,
    required this.timeController,
    required this.currencyCodes,
    required this.chooseIconTitle,
    required this.editIconTooltip,
    required this.editCurrencyTooltip,
    required this.nameHint,
    required this.noteHint,
    required this.categoryHint,
    required this.timeHint,
    required this.amountHint,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    final accent = _accentForKind(theme, kind);
    final accentBackground = _accentBackgroundForKind(theme, kind);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.card,
        borderRadius: BorderRadius.circular(18),
        border: theme.subtleBorder,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final amountWidth = _amountEditorWidth(constraints.maxWidth);

          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _EditableIconButton(
                iconKey: iconKey,
                kind: kind,
                iconOptions: iconOptions,
                chooseIconTitle: chooseIconTitle,
                editIconTooltip: editIconTooltip,
                onChanged: onIconChanged,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _InlineTextField(
                      controller: titleController,
                      hintText: nameHint,
                      textCapitalization: TextCapitalization.sentences,
                      style: TextStyle(
                        color: theme.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    _InlineTextField(
                      controller: noteController,
                      hintText: noteHint,
                      textCapitalization: TextCapitalization.sentences,
                      style: TextStyle(
                        color: theme.textSecondary,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: accentBackground,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: _InlineTextField(
                              controller: categoryController,
                              hintText: categoryHint,
                              textCapitalization: TextCapitalization.words,
                              style: TextStyle(
                                color: accent,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        SizedBox(
                          width: 54,
                          child: _InlineTextField(
                            controller: timeController,
                            hintText: timeHint,
                            keyboardType: TextInputType.datetime,
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp('[0-9:]'),
                              ),
                              LengthLimitingTextInputFormatter(5),
                            ],
                            style: TextStyle(
                              color: theme.textSecondary,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: amountWidth,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _InlineTextField(
                      controller: amountController,
                      hintText: amountHint,
                      textAlign: TextAlign.right,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp('[0-9., ]')),
                      ],
                      style: TextStyle(
                        color: accent,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    _CurrencyPickerText(
                      controller: currencyController,
                      currencyCodes: currencyCodes,
                      editCurrencyTooltip: editCurrencyTooltip,
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  double _amountEditorWidth(double availableWidth) {
    const reservedForIconAndGaps = 42.0 + 12.0 + 8.0;
    const minimumTextColumnWidth = 128.0;
    final maxAllowed =
        availableWidth - reservedForIconAndGaps - minimumTextColumnWidth;
    final target = availableWidth < 360
        ? 108.0
        : availableWidth < 420
        ? 132.0
        : 180.0;

    if (maxAllowed <= 0) {
      return 84;
    }

    return math.max(84.0, math.min(target, maxAllowed));
  }
}

class _EditableIconButton extends StatelessWidget {
  final String iconKey;
  final String kind;
  final List<MoTransactionIconOption> iconOptions;
  final String chooseIconTitle;
  final String editIconTooltip;
  final ValueChanged<String> onChanged;

  const _EditableIconButton({
    required this.iconKey,
    required this.kind,
    required this.iconOptions,
    required this.chooseIconTitle,
    required this.editIconTooltip,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    final accent = _accentForKind(theme, kind);
    final accentBackground = _accentBackgroundForKind(theme, kind);
    final options = iconOptions.isEmpty
        ? moTransactionIconOptions
        : iconOptions;

    return Tooltip(
      message: editIconTooltip,
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: () => _chooseIcon(context, options),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: accentBackground,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _iconFor(iconKey, options),
                  color: accent,
                  size: 21,
                ),
              ),
              Positioned(
                right: -2,
                bottom: -2,
                child: Container(
                  width: 17,
                  height: 17,
                  decoration: BoxDecoration(
                    color: theme.card,
                    shape: BoxShape.circle,
                    border: theme.subtleBorder,
                  ),
                  child: Icon(Icons.edit_rounded, color: accent, size: 10),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _chooseIcon(
    BuildContext context,
    List<MoTransactionIconOption> options,
  ) async {
    FocusManager.instance.primaryFocus?.unfocus();
    await SystemChannels.textInput.invokeMethod<void>('TextInput.hide');
    if (!context.mounted) {
      return;
    }

    final selected = await showMoBottomSheet<String>(
      context: context,
      maxHeightFactor: 0.82,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
      builder: (sheetContext) {
        return _IconPickerSheet(
          title: chooseIconTitle,
          kind: kind,
          selectedIconKey: iconKey,
          options: options,
        );
      },
    );

    if (selected != null) {
      onChanged(selected);
    }
  }
}
