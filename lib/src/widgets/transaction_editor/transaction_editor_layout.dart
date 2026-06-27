part of '../mo_transaction_editor.dart';

class _KeyboardAwareDialogLayout extends StatelessWidget {
  static const double _margin = 18;

  final Widget child;

  const _KeyboardAwareDialogLayout({required this.child});

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);

    return Material(
      type: MaterialType.transparency,
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(end: mediaQuery.viewInsets.bottom),
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutCubic,
        builder: (context, keyboardInset, child) {
          return CustomSingleChildLayout(
            delegate: _KeyboardAwareDialogLayoutDelegate(
              keyboardInset: keyboardInset,
              padding: mediaQuery.padding,
              margin: _margin,
            ),
            child: child,
          );
        },
        child: child,
      ),
    );
  }
}

class _KeyboardAwareDialogLayoutDelegate extends SingleChildLayoutDelegate {
  final double keyboardInset;
  final EdgeInsets padding;
  final double margin;

  const _KeyboardAwareDialogLayoutDelegate({
    required this.keyboardInset,
    required this.padding,
    required this.margin,
  });

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) {
    final size = constraints.biggest;
    final maxWidth = (size.width - padding.left - padding.right - margin * 2)
        .clamp(0.0, size.width);
    final bottomLimit = _bottomLimit(size);
    final maxHeight = (bottomLimit - padding.top - margin).clamp(
      0.0,
      size.height,
    );

    return BoxConstraints(maxWidth: maxWidth, maxHeight: maxHeight);
  }

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    final leftLimit = padding.left + margin;
    final rightLimit = size.width - padding.right - margin - childSize.width;
    final centeredLeft = (size.width - childSize.width) / 2;
    final left = rightLimit < leftLimit
        ? leftLimit
        : centeredLeft.clamp(leftLimit, rightLimit);
    final centeredTop = (size.height - childSize.height) / 2;
    final topLimit = padding.top + margin;
    final bottomLimit = _bottomLimit(size);
    final overlap = centeredTop + childSize.height - bottomLimit;
    final maxTop = bottomLimit - childSize.height;
    final resolvedTop = maxTop < topLimit
        ? topLimit
        : (overlap > 0 ? centeredTop - overlap : centeredTop).clamp(
            topLimit,
            maxTop,
          );

    return Offset(left, resolvedTop);
  }

  @override
  bool shouldRelayout(_KeyboardAwareDialogLayoutDelegate oldDelegate) {
    return oldDelegate.keyboardInset != keyboardInset ||
        oldDelegate.padding != padding ||
        oldDelegate.margin != margin;
  }

  double _bottomLimit(Size size) {
    final keyboardTop = size.height - keyboardInset;
    final safeBottom = size.height - padding.bottom;
    final bottom = keyboardInset > 0 ? keyboardTop : safeBottom;

    return bottom - margin;
  }
}
