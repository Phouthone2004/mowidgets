import 'package:flutter/material.dart';
import '../foundation/mo_theme.dart';

class MoCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;

  const MoCheckbox({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    return Checkbox(
      value: value,
      onChanged: onChanged,
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return theme.green;
        }
        return theme.cardLighter;
      }),
      checkColor: theme.onAccent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      side: theme.subtleBorder.top,
    );
  }
}

class MoRadio<T> extends StatelessWidget {
  final T value;
  final T groupValue;
  final ValueChanged<T?> onChanged;

  const MoRadio({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    return RadioGroup<T>(
      groupValue: groupValue,
      onChanged: onChanged,
      child: Radio<T>(
        value: value,
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return theme.green;
          }
          return theme.textSecondary.withValues(alpha: 0.64);
        }),
      ),
    );
  }
}

class MoSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const MoSwitch({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    return Switch(
      value: value,
      onChanged: onChanged,
      activeThumbColor: theme.green,
      activeTrackColor: theme.greenBackground,
      inactiveThumbColor: theme.card,
      inactiveTrackColor: theme.cardLighter,
    );
  }
}

class MoDropdown<T> extends StatelessWidget {
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;
  final String? hint;

  const MoDropdown({
    super.key,
    required this.value,
    required this.items,
    required this.onChanged,
    this.hint,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: theme.cardLighter,
        borderRadius: BorderRadius.circular(16),
        border: theme.subtleBorder,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          items: items,
          onChanged: onChanged,
          dropdownColor: theme.card,
          borderRadius: BorderRadius.circular(16),
          elevation: 8,
          icon: Icon(Icons.arrow_drop_down, color: theme.textSecondary),
          style: TextStyle(color: theme.textPrimary, fontSize: 16),
          hint: hint != null
              ? Text(hint!, style: TextStyle(color: theme.textSecondary))
              : null,
        ),
      ),
    );
  }
}
