import 'package:flutter/material.dart';

import '../foundation/mo_theme.dart';

enum MoSheetDismissDirection { down, up }

class MoSheetDragHandle extends StatelessWidget {
  final MoSheetDismissDirection dismissDirection;
  final EdgeInsetsGeometry margin;
  final String semanticsLabel;
  final VoidCallback? onDismissed;
  final GestureDragStartCallback? onVerticalDragStart;
  final GestureDragUpdateCallback? onVerticalDragUpdate;
  final GestureDragEndCallback? onVerticalDragEnd;
  final VoidCallback? onVerticalDragCancel;

  const MoSheetDragHandle({
    super.key,
    this.dismissDirection = MoSheetDismissDirection.down,
    this.margin = const EdgeInsets.only(bottom: 18),
    this.semanticsLabel = 'Dismiss sheet',
    this.onDismissed,
    this.onVerticalDragStart,
    this.onVerticalDragUpdate,
    this.onVerticalDragEnd,
    this.onVerticalDragCancel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    return Semantics(
      button: true,
      label: semanticsLabel,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _dismiss(context),
        onVerticalDragStart: onVerticalDragStart,
        onVerticalDragUpdate: onVerticalDragUpdate,
        onVerticalDragEnd: onVerticalDragEnd,
        onVerticalDragCancel: onVerticalDragCancel,
        child: Padding(
          padding: margin,
          child: SizedBox(
            width: double.infinity,
            height: 28,
            child: Center(
              child: Container(
                width: 42,
                height: 4,
                decoration: BoxDecoration(
                  color: theme.textSecondary.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _dismiss(BuildContext context) {
    onDismissed?.call();
    Navigator.of(context).maybePop();
  }
}
