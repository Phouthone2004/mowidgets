import 'package:flutter/material.dart';
import '../foundation/mo_theme.dart';
import 'mo_text.dart';

class MoExpansionTile extends StatelessWidget {
  final String title;
  final Widget child;
  final IconData? leadingIcon;
  final bool initiallyExpanded;

  const MoExpansionTile({
    super.key,
    required this.title,
    required this.child,
    this.leadingIcon,
    this.initiallyExpanded = false,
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
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: initiallyExpanded,
          leading: leadingIcon != null
              ? Icon(leadingIcon, color: theme.textSecondary)
              : null,
          title: MoText.h3(title),
          iconColor: theme.textPrimary,
          collapsedIconColor: theme.textSecondary,
          childrenPadding: const EdgeInsets.only(
            left: 16,
            right: 16,
            bottom: 16,
          ),
          children: [child],
        ),
      ),
    );
  }
}

class MoTooltip extends StatelessWidget {
  final String message;
  final Widget child;

  const MoTooltip({super.key, required this.message, required this.child});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    return Tooltip(
      message: message,
      decoration: BoxDecoration(
        color: theme.card,
        borderRadius: BorderRadius.circular(8),
        border: theme.subtleBorder,
      ),
      textStyle: TextStyle(color: theme.textPrimary, fontSize: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      preferBelow: false,
      child: child,
    );
  }
}
