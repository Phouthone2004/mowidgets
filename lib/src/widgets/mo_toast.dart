import 'package:flutter/material.dart';

import '../foundation/mo_theme.dart';
import 'mo_ringing_icon.dart';

enum MoToastPosition { top, bottom }

class MoToast {
  static OverlayEntry? _currentEntry;

  static void show(
    BuildContext context, {
    String? title,
    required String message,
    MoToastPosition position = MoToastPosition.top,
    IconData? icon = Icons.notifications_active,
    bool isError = false,
    Duration duration = const Duration(seconds: 4),
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    _currentEntry?.remove();
    _currentEntry = null;

    final overlayState = Overlay.of(context);
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    late final OverlayEntry overlayEntry;
    overlayEntry = OverlayEntry(
      builder: (context) {
        return _MoToastWidget(
          title: title,
          message: message,
          position: position,
          icon: icon,
          isError: isError,
          duration: duration,
          actionLabel: actionLabel,
          onAction: onAction,
          theme: theme,
          onDismiss: () {
            if (_currentEntry == overlayEntry) {
              _currentEntry?.remove();
              _currentEntry = null;
            }
          },
        );
      },
    );

    _currentEntry = overlayEntry;
    overlayState.insert(overlayEntry);
  }
}

class _MoToastWidget extends StatefulWidget {
  final String? title;
  final String message;
  final MoToastPosition position;
  final IconData? icon;
  final bool isError;
  final Duration duration;
  final String? actionLabel;
  final VoidCallback? onAction;
  final MoThemeColors theme;
  final VoidCallback onDismiss;

  const _MoToastWidget({
    required this.title,
    required this.message,
    required this.position,
    this.icon,
    required this.isError,
    required this.duration,
    this.actionLabel,
    this.onAction,
    required this.theme,
    required this.onDismiss,
  });

  @override
  State<_MoToastWidget> createState() => _MoToastWidgetState();
}

class _MoToastWidgetState extends State<_MoToastWidget>
    with TickerProviderStateMixin {
  late final AnimationController _entranceController;
  late final AnimationController _progressController;
  late final Animation<double> _unfoldAnimation;
  late final Animation<double> _fadeAnimation;
  bool _isDismissing = false;

  @override
  void initState() {
    super.initState();

    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _unfoldAnimation = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0, 0.6, curve: Curves.easeOutCubic),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.5, 1, curve: Curves.easeIn),
    );

    _progressController =
        AnimationController(vsync: this, duration: widget.duration)
          ..addStatusListener((status) {
            if (status == AnimationStatus.completed) {
              _dismiss();
            }
          });

    _entranceController.forward().then((_) {
      if (mounted) {
        _progressController.forward();
      }
    });
  }

  Future<void> _dismiss() async {
    if (_isDismissing) {
      return;
    }
    _isDismissing = true;

    if (mounted) {
      _progressController.stop();
      await _entranceController.reverse();
    }
    widget.onDismiss();
  }

  @override
  void dispose() {
    _entranceController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final topPadding = mq.padding.top + 16;
    final bottomPadding = mq.padding.bottom + 16;
    final primaryColor = widget.isError
        ? widget.theme.expense
        : widget.theme.green;
    final hasTitle = widget.title != null && widget.title!.trim().isNotEmpty;

    return Positioned(
      top: widget.position == MoToastPosition.top ? topPadding : null,
      bottom: widget.position == MoToastPosition.bottom ? bottomPadding : null,
      left: 16,
      right: 16,
      child: Material(
        color: Colors.transparent,
        child: SafeArea(
          child: Dismissible(
            key: UniqueKey(),
            direction: widget.position == MoToastPosition.top
                ? DismissDirection.up
                : DismissDirection.down,
            onDismissed: (_) => widget.onDismiss(),
            child: SizeTransition(
              sizeFactor: _unfoldAnimation,
              axisAlignment: widget.position == MoToastPosition.top ? -1 : 1,
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Container(
                  decoration: BoxDecoration(
                    color: widget.theme.card,
                    borderRadius: BorderRadius.circular(16),
                    border: widget.theme.subtleBorder,
                    boxShadow: [
                      BoxShadow(
                        color: widget.theme.shadow,
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 16, 8, 16),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (widget.icon != null) ...[
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: widget.theme.cardLighter,
                                    shape: BoxShape.circle,
                                  ),
                                  child: MoRingingIcon(
                                    icon: widget.icon!,
                                    color: primaryColor,
                                    size: 24,
                                  ),
                                ),
                                const SizedBox(width: 16),
                              ],
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (hasTitle) ...[
                                      Text(
                                        widget.title!,
                                        style: TextStyle(
                                          color: widget.theme.textPrimary,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                    ],
                                    Text(
                                      widget.message,
                                      style: TextStyle(
                                        color: widget.theme.textSecondary,
                                        fontSize: 14,
                                        height: 1.4,
                                      ),
                                    ),
                                    if (widget.actionLabel != null &&
                                        widget.onAction != null) ...[
                                      const SizedBox(height: 10),
                                      TextButton(
                                        onPressed: () {
                                          widget.onAction?.call();
                                          _dismiss();
                                        },
                                        style: TextButton.styleFrom(
                                          foregroundColor: primaryColor,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 6,
                                          ),
                                          minimumSize: Size.zero,
                                          tapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                        ),
                                        child: Text(
                                          widget.actionLabel!,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w900,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: Icon(
                                  Icons.close,
                                  color: widget.theme.textSecondary,
                                  size: 20,
                                ),
                                onPressed: _dismiss,
                              ),
                            ],
                          ),
                        ),
                        AnimatedBuilder(
                          animation: _progressController,
                          builder: (context, child) {
                            return Align(
                              alignment: Alignment.centerLeft,
                              child: FractionallySizedBox(
                                widthFactor: 1 - _progressController.value,
                                child: Container(
                                  height: 3,
                                  color: primaryColor,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
