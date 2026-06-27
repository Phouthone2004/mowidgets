import 'package:flutter/material.dart';
import '../foundation/mo_theme.dart';

class MoSearchBar extends StatelessWidget {
  final String hintText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onFilterPressed;
  final VoidCallback? onClear;
  final String clearTooltip;

  const MoSearchBar({
    super.key,
    this.hintText = 'Search...',
    this.controller,
    this.onChanged,
    this.onFilterPressed,
    this.onClear,
    this.clearTooltip = 'Clear',
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    return Container(
      decoration: BoxDecoration(
        color: theme.cardLighter,
        borderRadius: BorderRadius.circular(16),
        border: theme.subtleBorder,
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        cursorColor: theme.green,
        style: TextStyle(color: theme.textPrimary),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: theme.textSecondary.withValues(alpha: 0.5),
          ),
          prefixIcon: Icon(Icons.search, color: theme.textSecondary),
          suffixIcon: controller?.text.isNotEmpty == true
              ? IconButton(
                  tooltip: clearTooltip,
                  icon: Icon(Icons.close_rounded, color: theme.textSecondary),
                  onPressed: () {
                    controller?.clear();
                    onChanged?.call('');
                    onClear?.call();
                  },
                )
              : onFilterPressed != null
              ? IconButton(
                  icon: Icon(Icons.tune, color: theme.textSecondary),
                  onPressed: onFilterPressed,
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
      ),
    );
  }
}

class MoOtpInput extends StatelessWidget {
  final int length;
  final ValueChanged<String>? onCompleted;

  const MoOtpInput({super.key, this.length = 6, this.onCompleted});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(length, (index) {
        return Container(
          width: 48,
          height: 56,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: theme.cardLighter,
            borderRadius: BorderRadius.circular(12),
            border: theme.subtleBorder,
          ),
          child: const Text(
            '•',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        );
      }),
    );
  }
}
