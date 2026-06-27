import 'package:flutter/material.dart';
import '../foundation/mo_theme.dart';

class AppContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? width;
  final double? height;
  final bool isLighter; // Use cardLighter background if true
  final double borderRadius;

  const AppContainer({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.margin,
    this.width,
    this.height,
    this.isLighter = false,
    this.borderRadius = 24,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    return Container(
      width: width,
      height: height,
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: isLighter ? theme.cardLighter : theme.card,
        borderRadius: BorderRadius.circular(borderRadius),
        border: theme.subtleBorder,
      ),
      child: child,
    );
  }
}

class MoCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;

  const MoCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: theme.card,
        borderRadius: BorderRadius.circular(32),
        border: theme.subtleBorder,
      ),
      child: child,
    );
  }
}

class MoDivider extends StatelessWidget {
  final double height;
  final EdgeInsetsGeometry? padding;

  const MoDivider({super.key, this.height = 1, this.padding});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    return Padding(
      padding: padding ?? EdgeInsets.zero,
      child: Container(
        height: height,
        width: double.infinity,
        color: theme.divider,
      ),
    );
  }
}
