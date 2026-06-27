import 'package:flutter/material.dart';
import '../foundation/mo_theme.dart';
import 'mo_animations.dart';

enum MoButtonTone { neutral, success, warning, danger }

class MoPrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const MoPrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    return SizedBox(
      width: double.infinity,
      child: MoBouncer(
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: theme.primaryButtonBackground,
            foregroundColor: theme.primaryButtonForeground,
            padding: const EdgeInsets.symmetric(vertical: 16),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: theme.subtleBorder.top,
            ),
          ),
          child: Text(
            text,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
          ),
        ),
      ),
    );
  }
}

class MoSecondaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const MoSecondaryButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    return SizedBox(
      width: double.infinity,
      child: MoBouncer(
        child: TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
            backgroundColor: theme.card,
            foregroundColor: theme.textPrimary,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: theme.subtleBorder.top,
            ),
          ),
          child: Text(
            text,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
          ),
        ),
      ),
    );
  }
}

class MoActionButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback onPressed;
  final MoButtonTone tone;

  const MoActionButton({
    super.key,
    required this.text,
    required this.icon,
    required this.onPressed,
    this.tone = MoButtonTone.neutral,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    final colors = _colorsForTone(theme);

    return SizedBox(
      width: double.infinity,
      child: MoBouncer(
        child: TextButton.icon(
          onPressed: onPressed,
          icon: Icon(icon, size: 20),
          label: Text(text),
          style: TextButton.styleFrom(
            backgroundColor: colors.background,
            foregroundColor: colors.foreground,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
            textStyle: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 15,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: BorderSide(color: colors.border),
            ),
          ),
        ),
      ),
    );
  }

  ({Color background, Color foreground, Color border}) _colorsForTone(
    MoThemeColors theme,
  ) {
    switch (tone) {
      case MoButtonTone.success:
        return (
          background: theme.greenBackground,
          foreground: theme.green,
          border: theme.green.withValues(alpha: 0.28),
        );
      case MoButtonTone.warning:
        return (
          background: theme.warningBackground,
          foreground: theme.warning,
          border: theme.warning.withValues(alpha: 0.28),
        );
      case MoButtonTone.danger:
        return (
          background: theme.expenseBackground,
          foreground: theme.expense,
          border: theme.expense.withValues(alpha: 0.32),
        );
      case MoButtonTone.neutral:
        return (
          background: theme.card,
          foreground: theme.textPrimary,
          border: theme.subtleBorder.top.color,
        );
    }
  }
}

class MoIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? foregroundColor;

  const MoIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.backgroundColor,
    this.foregroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    final hasCustomBackground = backgroundColor != null;
    final effectiveBackground = backgroundColor ?? theme.iconBackground;
    final effectiveForeground =
        foregroundColor ??
        (hasCustomBackground ? theme.onAccent : theme.textPrimary);

    return MoBouncer(
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: effectiveBackground,
            shape: BoxShape.circle,
            border: Border.all(color: theme.subtleBorder.top.color),
          ),
          child: Icon(icon, color: effectiveForeground, size: 24),
        ),
      ),
    );
  }
}

class MoFloatingActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final bool isPrimary;
  final String? label;

  const MoFloatingActionButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.isPrimary = true,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    final foreground = isPrimary
        ? theme.primaryButtonForeground
        : theme.textPrimary;
    final background = isPrimary ? theme.primaryButtonBackground : theme.card;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(24),
      side: theme.subtleBorder.top,
    );

    return MoBouncer(
      child: label == null
          ? FloatingActionButton(
              onPressed: onPressed,
              backgroundColor: background,
              foregroundColor: foreground,
              elevation: 4,
              shape: shape,
              child: Icon(icon),
            )
          : FloatingActionButton.extended(
              onPressed: onPressed,
              backgroundColor: background,
              foregroundColor: foreground,
              elevation: 4,
              shape: shape,
              icon: Icon(icon),
              label: Text(
                label!,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
    );
  }
}
