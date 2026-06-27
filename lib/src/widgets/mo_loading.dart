import 'package:flutter/material.dart';
import '../foundation/mo_theme.dart';

class MoCircularProgress extends StatelessWidget {
  final double size;
  final double strokeWidth;
  final Color? color;

  const MoCircularProgress({
    super.key,
    this.size = 24.0,
    this.strokeWidth = 3.0,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    return SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator(
        strokeWidth: strokeWidth,
        valueColor: AlwaysStoppedAnimation<Color>(color ?? theme.green),
        backgroundColor: theme.divider,
      ),
    );
  }
}

class MoShimmer extends StatefulWidget {
  final double width;
  final double height;
  final double borderRadius;

  const MoShimmer({
    super.key,
    this.width = double.infinity,
    this.height = 16.0,
    this.borderRadius = 8.0,
  });

  @override
  State<MoShimmer> createState() => _MoShimmerState();
}

class _MoShimmerState extends State<MoShimmer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    _colorAnimation = ColorTween(
      begin: theme.cardLighter.withValues(alpha: 0.3),
      end: theme.cardLighter.withValues(alpha: 0.8),
    ).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _colorAnimation,
      builder: (context, child) {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            color: _colorAnimation.value,
            borderRadius: BorderRadius.circular(widget.borderRadius),
          ),
        );
      },
    );
  }
}
