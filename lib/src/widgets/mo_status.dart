import 'package:flutter/material.dart';
import '../foundation/mo_theme.dart';

enum MoChipVariant { success, warning, error, neutral }

class MoChip extends StatelessWidget {
  final String label;
  final MoChipVariant variant;
  final IconData? icon;

  const MoChip({
    super.key,
    required this.label,
    this.variant = MoChipVariant.neutral,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    Color backgroundColor;
    Color textColor;

    switch (variant) {
      case MoChipVariant.success:
        backgroundColor = theme.greenBackground;
        textColor = theme.green;
        break;
      case MoChipVariant.warning:
        backgroundColor = theme.warningBackground;
        textColor = theme.warning;
        break;
      case MoChipVariant.error:
        backgroundColor = theme.expenseBackground;
        textColor = theme.expense;
        break;
      case MoChipVariant.neutral:
        backgroundColor = theme.cardLighter;
        textColor = theme.textSecondary;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: textColor.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: textColor),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}

class MoBadge extends StatelessWidget {
  final int count;
  final Widget child;

  const MoBadge({super.key, required this.count, required this.child});

  @override
  Widget build(BuildContext context) {
    if (count <= 0) return child;
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        Positioned(
          right: -4,
          top: -4,
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: theme.expense,
              shape: BoxShape.circle,
            ),
            child: Text(
              count > 99 ? '99+' : count.toString(),
              style: TextStyle(
                color: theme.onSolid,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }
}
