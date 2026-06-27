part of '../mo_transaction_editor.dart';

class MoTransactionEditorDialog extends StatefulWidget {
  final MoEditableTransactionValue initialValue;
  final List<String> currencyCodes;
  final List<MoTransactionIconOption> iconOptions;
  final String title;
  final String saveLabel;
  final String cancelLabel;
  final String deleteLabel;
  final String deleteTitle;
  final String deleteMessage;
  final String chooseIconTitle;
  final String editIconTooltip;
  final String editCurrencyTooltip;
  final String nameHint;
  final String noteHint;
  final String categoryHint;
  final String timeHint;
  final String nameRequiredMessage;
  final String categoryRequiredMessage;
  final String amountRequiredMessage;
  final String currencyRequiredMessage;
  final String timeRequiredMessage;
  final String Function(double value) amountFormatter;
  final double? Function(String value) amountParser;
  final String amountHint;
  final VoidCallback? onHistory;
  final String historyTooltip;

  const MoTransactionEditorDialog({
    super.key,
    required this.initialValue,
    this.currencyCodes = const [],
    this.iconOptions = moTransactionIconOptions,
    this.title = 'Edit transaction',
    this.saveLabel = 'Confirm',
    this.cancelLabel = 'Cancel',
    this.deleteLabel = 'Delete',
    this.deleteTitle = 'Delete transaction?',
    this.deleteMessage = 'This transaction will be removed from the ledger.',
    this.chooseIconTitle = 'Choose icon',
    this.editIconTooltip = 'Edit icon',
    this.editCurrencyTooltip = 'Edit currency',
    this.nameHint = 'Name',
    this.noteHint = 'Note',
    this.categoryHint = 'Category',
    this.timeHint = 'HH:mm',
    this.nameRequiredMessage = 'Enter a transaction name.',
    this.categoryRequiredMessage = 'Enter a category.',
    this.amountRequiredMessage = 'Enter an amount greater than zero.',
    this.currencyRequiredMessage = 'Enter a currency.',
    this.timeRequiredMessage = 'Enter time as HH:mm.',
    this.amountFormatter = _defaultAmountFormatter,
    this.amountParser = _defaultAmountParser,
    this.amountHint = '0.00',
    this.onHistory,
    this.historyTooltip = 'View history',
  });

  @override
  State<MoTransactionEditorDialog> createState() =>
      _MoTransactionEditorDialogState();
}

Future<MoTransactionEditResult?> showMoTransactionEditorDialog({
  required BuildContext context,
  required MoEditableTransactionValue initialValue,
  List<String> currencyCodes = const [],
  List<MoTransactionIconOption> iconOptions = moTransactionIconOptions,
  String title = 'Edit transaction',
  String saveLabel = 'Confirm',
  String cancelLabel = 'Cancel',
  String deleteLabel = 'Delete',
  String deleteTitle = 'Delete transaction?',
  String deleteMessage = 'This transaction will be removed from the ledger.',
  String chooseIconTitle = 'Choose icon',
  String editIconTooltip = 'Edit icon',
  String editCurrencyTooltip = 'Edit currency',
  String nameHint = 'Name',
  String noteHint = 'Note',
  String categoryHint = 'Category',
  String timeHint = 'HH:mm',
  String nameRequiredMessage = 'Enter a transaction name.',
  String categoryRequiredMessage = 'Enter a category.',
  String amountRequiredMessage = 'Enter an amount greater than zero.',
  String currencyRequiredMessage = 'Enter a currency.',
  String timeRequiredMessage = 'Enter time as HH:mm.',
  String Function(double value) amountFormatter = _defaultAmountFormatter,
  double? Function(String value) amountParser = _defaultAmountParser,
  String amountHint = '0.00',
  VoidCallback? onHistory,
  String historyTooltip = 'View history',
}) {
  final theme = Theme.of(context).extension<MoThemeColors>()!;

  return showGeneralDialog<MoTransactionEditResult>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: theme.barrier,
    transitionDuration: const Duration(milliseconds: 220),
    pageBuilder: (dialogContext, animation, secondaryAnimation) {
      return MoTransactionEditorDialog(
        initialValue: initialValue,
        currencyCodes: currencyCodes,
        iconOptions: iconOptions,
        title: title,
        saveLabel: saveLabel,
        cancelLabel: cancelLabel,
        deleteLabel: deleteLabel,
        deleteTitle: deleteTitle,
        deleteMessage: deleteMessage,
        chooseIconTitle: chooseIconTitle,
        editIconTooltip: editIconTooltip,
        editCurrencyTooltip: editCurrencyTooltip,
        nameHint: nameHint,
        noteHint: noteHint,
        categoryHint: categoryHint,
        timeHint: timeHint,
        nameRequiredMessage: nameRequiredMessage,
        categoryRequiredMessage: categoryRequiredMessage,
        amountRequiredMessage: amountRequiredMessage,
        currencyRequiredMessage: currencyRequiredMessage,
        timeRequiredMessage: timeRequiredMessage,
        amountFormatter: amountFormatter,
        amountParser: amountParser,
        amountHint: amountHint,
        onHistory: onHistory,
        historyTooltip: historyTooltip,
      );
    },
    transitionBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );

      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.035),
            end: Offset.zero,
          ).animate(curved),
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.96, end: 1).animate(curved),
            child: child,
          ),
        ),
      );
    },
  );
}

class _MoTransactionEditorDialogState extends State<MoTransactionEditorDialog> {
  late String _iconKey;
  late final TextEditingController _titleController;
  late final TextEditingController _noteController;
  late final TextEditingController _categoryController;
  late final TextEditingController _amountController;
  late final TextEditingController _currencyController;
  late final TextEditingController _timeController;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    final value = widget.initialValue;
    _iconKey = value.iconKey;
    _titleController = TextEditingController(text: value.title);
    _noteController = TextEditingController(text: value.note);
    _categoryController = TextEditingController(text: value.category);
    _amountController = TextEditingController(
      text: widget.amountFormatter(value.amount),
    );
    _currencyController = TextEditingController(text: value.currency);
    _timeController = TextEditingController(
      text: _formatTime(value.occurredAt),
    );
    _currencyController.addListener(_onCurrencyChanged);
  }

  @override
  void dispose() {
    _currencyController.removeListener(_onCurrencyChanged);
    _titleController.dispose();
    _noteController.dispose();
    _categoryController.dispose();
    _amountController.dispose();
    _currencyController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  void _onCurrencyChanged() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    final accent = _accentForKind(theme, widget.initialValue.kind);

    return _KeyboardAwareDialogLayout(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: Material(
          color: theme.card,
          borderRadius: BorderRadius.circular(24),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Icon(Icons.edit_rounded, color: accent, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        widget.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: theme.textPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                _EditablePreviewCard(
                  iconKey: _iconKey,
                  kind: widget.initialValue.kind,
                  iconOptions: widget.iconOptions,
                  onIconChanged: (value) => setState(() => _iconKey = value),
                  titleController: _titleController,
                  noteController: _noteController,
                  categoryController: _categoryController,
                  amountController: _amountController,
                  currencyController: _currencyController,
                  timeController: _timeController,
                  currencyCodes: _effectiveCurrencyCodes(),
                  chooseIconTitle: widget.chooseIconTitle,
                  editIconTooltip: widget.editIconTooltip,
                  editCurrencyTooltip: widget.editCurrencyTooltip,
                  nameHint: widget.nameHint,
                  noteHint: widget.noteHint,
                  categoryHint: widget.categoryHint,
                  timeHint: widget.timeHint,
                  amountHint: widget.amountHint,
                ),
                if (_errorText != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    _errorText!,
                    style: TextStyle(
                      color: theme.expense,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                Row(
                  children: [
                    IconButton(
                      tooltip: widget.deleteLabel,
                      onPressed: _confirmDelete,
                      icon: const Icon(Icons.delete_outline_rounded),
                      color: theme.expense,
                    ),
                    if (widget.onHistory != null)
                      IconButton(
                        tooltip: widget.historyTooltip,
                        onPressed: widget.onHistory,
                        icon: const Icon(Icons.manage_history_rounded),
                        color: theme.info,
                      ),
                    const Spacer(),
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(
                        widget.cancelLabel,
                        style: TextStyle(
                          color: theme.textSecondary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: _save,
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        backgroundColor: theme.green,
                        foregroundColor: theme.onAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        widget.saveLabel,
                        style: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<String> _effectiveCurrencyCodes() {
    final codes = <String>{
      ...widget.currencyCodes.map((code) => code.trim().toUpperCase()),
      _currencyController.text.trim().toUpperCase(),
    }..removeWhere((code) => code.isEmpty);

    return codes.toList(growable: false);
  }

  void _save() {
    final title = _cleanText(_titleController.text);
    final note = _cleanText(_noteController.text);
    final category = _cleanText(_categoryController.text);
    final currency = _cleanText(_currencyController.text).toUpperCase();
    final amount = widget.amountParser(_amountController.text);
    final time = _parseTime(_timeController.text);

    if (title.isEmpty) {
      setState(() => _errorText = widget.nameRequiredMessage);
      return;
    }
    if (category.isEmpty) {
      setState(() => _errorText = widget.categoryRequiredMessage);
      return;
    }
    if (amount == null || amount <= 0) {
      setState(() => _errorText = widget.amountRequiredMessage);
      return;
    }
    if (currency.isEmpty) {
      setState(() => _errorText = widget.currencyRequiredMessage);
      return;
    }
    if (time == null) {
      setState(() => _errorText = widget.timeRequiredMessage);
      return;
    }

    final base = widget.initialValue.occurredAt.toLocal();
    final occurredAt = DateTime(
      base.year,
      base.month,
      base.day,
      time.hour,
      time.minute,
    );

    Navigator.of(context).pop(
      MoTransactionEditResult.save(
        widget.initialValue.copyWith(
          iconKey: _iconKey,
          title: title,
          note: note,
          category: category,
          amount: amount,
          currency: currency,
          occurredAt: occurredAt,
        ),
      ),
    );
  }

  Future<void> _confirmDelete() async {
    final confirmed = await MoDialogs.showAnimatedDialog<bool>(
      context,
      builder: (dialogContext) {
        final theme = Theme.of(dialogContext).extension<MoThemeColors>()!;

        return AlertDialog(
          backgroundColor: theme.card,
          surfaceTintColor: Colors.transparent,
          title: Text(
            widget.deleteTitle,
            style: TextStyle(
              color: theme.textPrimary,
              fontWeight: FontWeight.w900,
            ),
          ),
          content: Text(
            widget.deleteMessage,
            style: TextStyle(color: theme.textSecondary, height: 1.35),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(
                widget.cancelLabel,
                style: TextStyle(color: theme.textSecondary),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(
                widget.deleteLabel,
                style: TextStyle(
                  color: theme.expense,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (!mounted || confirmed != true) {
      return;
    }

    Navigator.of(context).pop(const MoTransactionEditResult.delete());
  }
}
