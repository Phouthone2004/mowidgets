import 'package:flutter/material.dart';

class MoStaggeredEntrance extends StatefulWidget {
  final Widget child;
  final int index;
  final Duration delay;
  final Duration duration;
  final double verticalOffset;
  final bool slideFromTop;
  final bool slideEnabled;

  const MoStaggeredEntrance({
    super.key,
    required this.child,
    this.index = 0,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 700),
    this.verticalOffset = 0.25,
    this.slideFromTop = false,
    this.slideEnabled = true,
  });

  @override
  State<MoStaggeredEntrance> createState() => _MoStaggeredEntranceState();
}

class _MoStaggeredEntranceState extends State<MoStaggeredEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: widget.duration);

    final curve = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutExpo,
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(curve);
    _slideAnimation = Tween<Offset>(
      begin: Offset(
        0,
        widget.slideFromTop ? -widget.verticalOffset : widget.verticalOffset,
      ),
      end: Offset.zero,
    ).animate(curve);

    _startAnimation();
  }

  void _startAnimation() {
    if (widget.delay == Duration.zero) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _controller.forward();
        }
      });
      return;
    }

    Future<void>.delayed(widget.delay, () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.slideEnabled) {
      return FadeTransition(opacity: _fadeAnimation, child: widget.child);
    }

    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(position: _slideAnimation, child: widget.child),
    );
  }
}
