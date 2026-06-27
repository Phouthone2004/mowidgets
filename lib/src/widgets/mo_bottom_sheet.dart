import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../foundation/mo_theme.dart';
import 'mo_sheet_handle.dart';

Future<T?> showMoBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
  double maxWidth = 560,
  double maxHeightFactor = 0.92,
  EdgeInsetsGeometry padding = const EdgeInsets.fromLTRB(20, 0, 20, 22),
  bool scrollable = true,
}) {
  final theme = Theme.of(context).extension<MoThemeColors>()!;

  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    isDismissible: barrierDismissible,
    enableDrag: true,
    backgroundColor: theme.transparent,
    builder: (sheetContext) {
      return MoBottomSheetFrame(
        maxWidth: maxWidth,
        maxHeightFactor: maxHeightFactor,
        padding: padding,
        scrollable: scrollable,
        child: builder(sheetContext),
      );
    },
  );
}

class MoBottomSheetFrame extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double maxWidth;
  final double maxHeightFactor;
  final bool avoidKeyboard;
  final bool scrollable;

  const MoBottomSheetFrame({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.fromLTRB(20, 0, 20, 22),
    this.maxWidth = 560,
    this.maxHeightFactor = 0.92,
    this.avoidKeyboard = true,
    this.scrollable = true,
  });

  @override
  State<MoBottomSheetFrame> createState() => _MoBottomSheetFrameState();
}

class _MoBottomSheetFrameState extends State<MoBottomSheetFrame> {
  static const double _dismissDistance = 48;
  static const double _dismissVelocity = 560;
  static const double _maxOppositeDragOffset = 56;
  static const Duration _snapBackDuration = Duration(milliseconds: 180);

  double _dragOffset = 0;
  bool _isDragging = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    final size = MediaQuery.sizeOf(context);
    final bottomInset = widget.avoidKeyboard
        ? MediaQuery.viewInsetsOf(context).bottom
        : 0.0;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(bottom: bottomInset),
        child: Align(
          alignment: Alignment.bottomCenter,
          child: AnimatedContainer(
            duration: _isDragging ? Duration.zero : _snapBackDuration,
            curve: Curves.easeOutCubic,
            transform: Matrix4.translationValues(0, _dragOffset, 0),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: widget.maxWidth,
                maxHeight: size.height * widget.maxHeightFactor,
              ),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: theme.card,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                  border: theme.subtleBorder,
                  boxShadow: [
                    BoxShadow(
                      color: theme.shadow,
                      blurRadius: 24,
                      offset: const Offset(0, -10),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    MoSheetDragHandle(
                      margin: const EdgeInsets.fromLTRB(0, 10, 0, 4),
                      onVerticalDragStart: _handleDragStart,
                      onVerticalDragUpdate: _handleDragUpdate,
                      onVerticalDragEnd: _handleDragEnd,
                      onVerticalDragCancel: _resetDrag,
                    ),
                    Flexible(fit: FlexFit.loose, child: _buildContent()),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    if (!widget.scrollable) {
      return Padding(padding: widget.padding, child: widget.child);
    }

    return SingleChildScrollView(padding: widget.padding, child: widget.child);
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
      _dragOffset = next >= 0 ? next : math.max(next, -_maxOppositeDragOffset);
    });
  }

  void _handleDragEnd(DragEndDetails details) {
    final velocity = details.primaryVelocity ?? 0;
    final shouldDismiss =
        velocity > _dismissVelocity || _dragOffset >= _dismissDistance;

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
