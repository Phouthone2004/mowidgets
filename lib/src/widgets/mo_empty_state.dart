import 'package:flutter/material.dart';
import '../foundation/mo_theme.dart';
import 'mo_text.dart';

class MoEmptyState extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Widget? actionButton;

  const MoEmptyState({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.actionButton,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: theme.cardLighter,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 64,
                color: theme.textSecondary.withValues(alpha: 0.5),
              ),
            ),
            const SizedBox(height: 24),
            MoText.h3(title, textAlign: TextAlign.center),
            const SizedBox(height: 8),
            MoText.body(
              subtitle,
              textAlign: TextAlign.center,
              color: theme.textSecondary,
            ),
            if (actionButton != null) ...[
              const SizedBox(height: 24),
              actionButton!,
            ],
          ],
        ),
      ),
    );
  }
}
