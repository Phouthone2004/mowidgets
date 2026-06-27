import 'package:flutter/material.dart';
import '../foundation/mo_theme.dart';
import 'mo_text.dart';

class AppGradientIcon extends StatelessWidget {
  final IconData icon;
  final Gradient gradient;
  final double size;
  final double padding;

  const AppGradientIcon({
    super.key,
    required this.icon,
    required this.gradient,
    this.size = 56,
    this.padding = 1.5,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(shape: BoxShape.circle, gradient: gradient),
      child: Container(
        decoration: BoxDecoration(color: theme.card, shape: BoxShape.circle),
        child: Icon(icon, color: theme.textPrimary, size: size * 0.45),
      ),
    );
  }
}

class MoTransactionTile extends StatelessWidget {
  final IconData icon;
  final Gradient iconGradient;
  final String title;
  final String subtitle;
  final String amount;
  final VoidCallback? onTap;

  const MoTransactionTile({
    super.key,
    required this.icon,
    required this.iconGradient,
    required this.title,
    required this.subtitle,
    required this.amount,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: Row(
          children: [
            AppGradientIcon(icon: icon, gradient: iconGradient, size: 48),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MoText.body(title, textAlign: TextAlign.left),
                  const SizedBox(height: 4),
                  MoText.caption(subtitle),
                ],
              ),
            ),
            MoText.amount(amount),
          ],
        ),
      ),
    );
  }
}

class AppTopBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final Widget? leading;

  const AppTopBar({super.key, required this.title, this.actions, this.leading});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    return AppBar(
      backgroundColor: theme.background.withValues(alpha: 0.8),
      elevation: 0,
      centerTitle: true,
      title: MoText.h3(title),
      leading: leading,
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class AppTopSheet {
  static void show(
    BuildContext context, {
    required String message,
    required IconData icon,
    Color? iconColor,
  }) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    OverlayEntry? entry;
    entry = OverlayEntry(
      builder: (context) {
        return Positioned(
          top: MediaQuery.of(context).padding.top + 16,
          left: 16,
          right: 16,
          child: Material(
            color: Colors.transparent,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: -100.0, end: 0.0),
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
              builder: (context, value, child) {
                return Transform.translate(
                  offset: Offset(0, value),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: theme.card,
                      borderRadius: BorderRadius.circular(16),
                      border: theme.subtleBorder,
                      boxShadow: [
                        BoxShadow(
                          color: theme.shadow,
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(icon, color: iconColor ?? theme.green),
                        const SizedBox(width: 12),
                        Expanded(child: MoText.body(message)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );

    Overlay.of(context).insert(entry);

    Future.delayed(const Duration(seconds: 3), () {
      entry?.remove();
    });
  }
}
