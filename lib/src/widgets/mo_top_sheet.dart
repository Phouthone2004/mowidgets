import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../foundation/mo_theme.dart';
import 'mo_sheet_handle.dart';

Future<T?> showMoTopSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
  String barrierLabel = 'Dismiss',
}) {
  final theme = Theme.of(context).extension<MoThemeColors>()!;

  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    barrierLabel: barrierLabel,
    barrierColor: theme.barrier,
    transitionDuration: const Duration(milliseconds: 220),
    pageBuilder: (context, animation, secondaryAnimation) {
      return MoTopSheet(child: Builder(builder: builder));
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
            begin: const Offset(0, -0.08),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}

class MoTopSheet extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double maxWidth;
  final double maxHeightFactor;

  const MoTopSheet({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.fromLTRB(16, 10, 16, 16),
    this.maxWidth = 720,
    this.maxHeightFactor = 0.82,
  });

  @override
  State<MoTopSheet> createState() => _MoTopSheetState();
}

class _MoTopSheetState extends State<MoTopSheet> {
  static const double _dismissDistance = 44;
  static const double _dismissVelocity = 520;
  static const double _maxOppositeDragOffset = 72;
  static const Duration _snapBackDuration = Duration(milliseconds: 180);

  double _dragOffset = 0;
  bool _isDragging = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    final size = MediaQuery.sizeOf(context);

    return SafeArea(
      bottom: false,
      child: Align(
        alignment: Alignment.topCenter,
        child: AnimatedContainer(
          duration: _isDragging ? Duration.zero : _snapBackDuration,
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(0, _dragOffset, 0),
          child: Material(
            color: Colors.transparent,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: widget.maxWidth,
                maxHeight: size.height * widget.maxHeightFactor,
              ),
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 10),
                padding: widget.padding,
                decoration: BoxDecoration(
                  color: theme.card,
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(24),
                  ),
                  border: theme.subtleBorder,
                  boxShadow: [
                    BoxShadow(
                      color: theme.shadow,
                      blurRadius: 24,
                      offset: const Offset(0, 12),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(fit: FlexFit.loose, child: widget.child),
                    MoSheetDragHandle(
                      dismissDirection: MoSheetDismissDirection.up,
                      margin: const EdgeInsets.only(top: 12),
                      semanticsLabel: 'Dismiss top sheet',
                      onVerticalDragStart: _handleDragStart,
                      onVerticalDragUpdate: _handleDragUpdate,
                      onVerticalDragEnd: _handleDragEnd,
                      onVerticalDragCancel: _resetDrag,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _handleDragStart(DragStartDetails details) {
    if (_isDragging) {
      return;
    }
    setState(() => _isDragging = true);
  }

  void _handleDragUpdate(DragUpdateDetails details) {
    final delta = details.primaryDelta ?? 0;
    final next = _dragOffset + delta;

    setState(() {
      _isDragging = true;
      _dragOffset = next <= 0 ? next : math.min(next, _maxOppositeDragOffset);
    });
  }

  void _handleDragEnd(DragEndDetails details) {
    final velocity = details.primaryVelocity ?? 0;
    final shouldDismiss =
        velocity < -_dismissVelocity || _dragOffset <= -_dismissDistance;

    if (shouldDismiss) {
      Navigator.of(context).maybePop();
      return;
    }

    _resetDrag();
  }

  void _resetDrag() {
    if (!mounted) {
      return;
    }
    setState(() {
      _isDragging = false;
      _dragOffset = 0;
    });
  }
}
