import 'package:flutter/material.dart';
import '../foundation/mo_theme.dart';

enum MoTextVariant {
  h1, // Huge titles (Balance)
  h2, // Screen titles
  h3, // Section titles
  body, // Standard text
  caption, // Small text
  amount, // Used for money amounts
}

class MoText extends StatelessWidget {
  final String text;
  final MoTextVariant variant;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  const MoText(
    this.text, {
    super.key,
    this.variant = MoTextVariant.body,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  // Convenience constructors
  factory MoText.h1(String text, {Color? color, TextAlign? textAlign}) =>
      MoText(
        text,
        variant: MoTextVariant.h1,
        color: color,
        textAlign: textAlign,
      );
  factory MoText.h2(String text, {Color? color, TextAlign? textAlign}) =>
      MoText(
        text,
        variant: MoTextVariant.h2,
        color: color,
        textAlign: textAlign,
      );
  factory MoText.h3(String text, {Color? color, TextAlign? textAlign}) =>
      MoText(
        text,
        variant: MoTextVariant.h3,
        color: color,
        textAlign: textAlign,
      );
  factory MoText.body(String text, {Color? color, TextAlign? textAlign}) =>
      MoText(
        text,
        variant: MoTextVariant.body,
        color: color,
        textAlign: textAlign,
      );
  factory MoText.caption(String text, {Color? color, TextAlign? textAlign}) =>
      MoText(
        text,
        variant: MoTextVariant.caption,
        color: color,
        textAlign: textAlign,
      );
  factory MoText.amount(String text, {Color? color, TextAlign? textAlign}) =>
      MoText(
        text,
        variant: MoTextVariant.amount,
        color: color,
        textAlign: textAlign,
      );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    TextStyle style;
    switch (variant) {
      case MoTextVariant.h1:
        style = TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: color ?? theme.textPrimary,
        );
        break;
      case MoTextVariant.h2:
        style = TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: color ?? theme.textPrimary,
        );
        break;
      case MoTextVariant.h3:
        style = TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: color ?? theme.textPrimary,
        );
        break;
      case MoTextVariant.body:
        style = TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.normal,
          color: color ?? theme.textPrimary,
        );
        break;
      case MoTextVariant.caption:
        style = TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.normal,
          color: color ?? theme.textSecondary,
        );
        break;
      case MoTextVariant.amount:
        style = TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: color ?? theme.textPrimary,
        );
        break;
    }

    return Text(
      text,
      style: style,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

class MoAutoFitText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final int maxLines;
  final TextAlign textAlign;
  final TextOverflow overflow;
  final double minFontSize;

  const MoAutoFitText(
    this.text, {
    super.key,
    required this.style,
    this.maxLines = 1,
    this.textAlign = TextAlign.start,
    this.overflow = TextOverflow.ellipsis,
    this.minFontSize = 9,
  });

  @override
  Widget build(BuildContext context) {
    final direction = Directionality.of(context);
    final textScaler = MediaQuery.textScalerOf(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final baseFontSize = style.fontSize ?? 14;
        final fittedFontSize = _fitFontSize(
          text: text,
          style: style,
          baseFontSize: baseFontSize,
          constraints: constraints,
          direction: direction,
          textScaler: textScaler,
        );

        return Text(
          text,
          maxLines: maxLines,
          overflow: overflow,
          textAlign: textAlign,
          style: style.copyWith(fontSize: fittedFontSize),
        );
      },
    );
  }

  double _fitFontSize({
    required String text,
    required TextStyle style,
    required double baseFontSize,
    required BoxConstraints constraints,
    required TextDirection direction,
    required TextScaler textScaler,
  }) {
    final maxWidth = constraints.maxWidth;
    if (maxWidth <= 0 || maxWidth.isInfinite) {
      return baseFontSize;
    }

    final minSize = minFontSize.clamp(1.0, baseFontSize);
    var low = minSize;
    var high = baseFontSize;

    for (var i = 0; i < 8; i += 1) {
      final mid = (low + high) / 2;
      if (_fits(
        text: text,
        style: style.copyWith(fontSize: mid),
        constraints: constraints,
        direction: direction,
        textScaler: textScaler,
      )) {
        low = mid;
      } else {
        high = mid;
      }
    }

    return low;
  }

  bool _fits({
    required String text,
    required TextStyle style,
    required BoxConstraints constraints,
    required TextDirection direction,
    required TextScaler textScaler,
  }) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      maxLines: maxLines,
      textAlign: textAlign,
      textDirection: direction,
      textScaler: textScaler,
    )..layout(maxWidth: constraints.maxWidth);
    final heightFits =
        constraints.maxHeight.isInfinite ||
        painter.height <= constraints.maxHeight + 0.5;

    return !painter.didExceedMaxLines &&
        painter.width <= constraints.maxWidth + 0.5 &&
        heightFits;
  }
}

class MoAnimatedNumberText extends StatefulWidget {
  final double value;
  final String Function(double value) formatter;
  final TextStyle style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final Duration duration;
  final Curve curve;
  final bool animateInitialValue;

  const MoAnimatedNumberText({
    super.key,
    required this.value,
    required this.formatter,
    required this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.duration = const Duration(milliseconds: 650),
    this.curve = Curves.easeOutCubic,
    this.animateInitialValue = true,
  });

  @override
  State<MoAnimatedNumberText> createState() => _MoAnimatedNumberTextState();
}

class _MoAnimatedNumberTextState extends State<MoAnimatedNumberText>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    final begin = widget.animateInitialValue ? 0.0 : widget.value;
    _setAnimation(begin: begin, end: widget.value);
    if (!widget.animateInitialValue || widget.duration == Duration.zero) {
      _controller.value = 1;
    } else {
      _controller.forward();
    }
  }

  @override
  void didUpdateWidget(MoAnimatedNumberText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration) {
      _controller.duration = widget.duration;
    }
    if (oldWidget.value != widget.value ||
        oldWidget.curve != widget.curve ||
        oldWidget.duration != widget.duration) {
      _setAnimation(begin: _animation.value, end: widget.value);
      if (widget.duration == Duration.zero) {
        _controller.value = 1;
      } else {
        _controller.forward(from: 0);
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _setAnimation({required double begin, required double end}) {
    _animation = Tween<double>(
      begin: begin,
      end: end,
    ).animate(CurvedAnimation(parent: _controller, curve: widget.curve));
  }

  @override
  Widget build(BuildContext context) {
    final disableAnimations =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (disableAnimations) {
      return Text(
        widget.formatter(widget.value),
        textAlign: widget.textAlign,
        maxLines: widget.maxLines,
        overflow: widget.overflow,
        style: widget.style,
      );
    }

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Text(
          widget.formatter(_animation.value),
          textAlign: widget.textAlign,
          maxLines: widget.maxLines,
          overflow: widget.overflow,
          style: widget.style,
        );
      },
    );
  }
}
