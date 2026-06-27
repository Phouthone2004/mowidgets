part of '../mo_chat.dart';

class MoChatComposer extends StatefulWidget {
  final ValueChanged<String> onSendMessage;
  final VoidCallback? onAttachFile;
  final VoidCallback? onOpenCamera;
  final VoidCallback? onVoiceInput;
  final String hintText;
  final Widget? actionAbovePrimary;
  final ValueChanged<String>? onTextChanged;

  const MoChatComposer({
    super.key,
    required this.onSendMessage,
    this.onAttachFile,
    this.onOpenCamera,
    this.onVoiceInput,
    this.hintText = 'Type a message',
    this.actionAbovePrimary,
    this.onTextChanged,
  });

  @override
  State<MoChatComposer> createState() => _MoChatComposerState();
}

class _MoChatComposerState extends State<MoChatComposer>
    with WidgetsBindingObserver {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;
  bool _hasMessage = false;
  double _lastKeyboardInset = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _controller = TextEditingController()..addListener(_syncActionState);
    _focusNode = FocusNode();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_lastKeyboardInset == 0) {
      _lastKeyboardInset = MediaQuery.viewInsetsOf(context).bottom;
    }
  }

  @override
  void didChangeMetrics() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }

      final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;
      final keyboardClosed = _lastKeyboardInset > 0 && keyboardInset == 0;
      _lastKeyboardInset = keyboardInset;

      if (keyboardClosed && _focusNode.hasFocus) {
        _focusNode.unfocus();
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller
      ..removeListener(_syncActionState)
      ..dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _syncActionState() {
    final text = _controller.text;
    widget.onTextChanged?.call(text);
    final nextHasMessage = text.trim().isNotEmpty;
    if (nextHasMessage == _hasMessage) {
      return;
    }

    setState(() {
      _hasMessage = nextHasMessage;
    });
  }

  void _submitMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      return;
    }

    widget.onSendMessage(text);
    _controller.clear();
  }

  double _singleLineHintFontSize(
    BuildContext context, {
    required double maxWidth,
  }) {
    const baseSize = 15.0;
    const minSize = 10.0;
    final availableWidth = math.max(0.0, maxWidth);
    if (availableWidth == 0 || widget.hintText.isEmpty) {
      return baseSize;
    }

    for (var size = baseSize; size >= minSize; size -= 0.5) {
      final painter = TextPainter(
        text: TextSpan(
          text: widget.hintText,
          style: TextStyle(fontSize: size, height: 1.25),
        ),
        maxLines: 1,
        textDirection: Directionality.of(context),
      )..layout(maxWidth: availableWidth);

      if (!painter.didExceedMaxLines) {
        return size;
      }
    }

    return minSize;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Container(
              constraints: const BoxConstraints(minHeight: 46),
              decoration: BoxDecoration(
                color: theme.card,
                borderRadius: BorderRadius.circular(26),
                boxShadow: [
                  BoxShadow(
                    color: theme.shadow.withValues(alpha: 0.18),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _MoComposerIconButton(
                    icon: Icons.attach_file_rounded,
                    tooltip: 'Attach file',
                    onPressed: widget.onAttachFile,
                  ),
                  _MoComposerIconButton(
                    icon: Icons.photo_camera_outlined,
                    tooltip: 'Open camera',
                    onPressed: widget.onOpenCamera,
                  ),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final hintFontSize = _singleLineHintFontSize(
                          context,
                          maxWidth: constraints.maxWidth - 16,
                        );

                        return TextField(
                          controller: _controller,
                          focusNode: _focusNode,
                          minLines: 1,
                          maxLines: 5,
                          textInputAction: TextInputAction.send,
                          onSubmitted: (_) => _submitMessage(),
                          onTapOutside: (_) => _focusNode.unfocus(),
                          cursorColor: theme.green,
                          style: TextStyle(
                            color: theme.textPrimary,
                            fontSize: 15,
                            height: 1.25,
                          ),
                          decoration: InputDecoration(
                            hintText: widget.hintText,
                            hintMaxLines: 1,
                            hintStyle: TextStyle(
                              color: theme.textSecondary.withValues(
                                alpha: 0.42,
                              ),
                              fontSize: hintFontSize,
                              height: 1.25,
                            ),
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 13,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  if (!_hasMessage)
                    _MoComposerIconButton(
                      icon: Icons.mic_none_rounded,
                      tooltip: 'Voice input',
                      onPressed: widget.onVoiceInput,
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.actionAbovePrimary != null) ...[
                widget.actionAbovePrimary!,
                if (_hasMessage) const SizedBox(height: 8),
              ],
              if (_hasMessage) _MoComposerActionButton(onSend: _submitMessage),
            ],
          ),
        ],
      ),
    );
  }
}

class _MoChatTopBar extends StatelessWidget {
  final String title;
  final String? subtitle;
  final List<Widget> actions;
  final Widget? leading;
  final Widget? titleContent;

  const _MoChatTopBar({
    required this.title,
    this.subtitle,
    this.actions = const [],
    this.leading,
    this.titleContent,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      child: SizedBox(
        height: 64,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final centerWidth = (constraints.maxWidth - 208).clamp(
                96.0,
                320.0,
              );

              return Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child:
                        leading ??
                        Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: theme.greenBackground,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: theme.green.withValues(alpha: 0.2),
                              width: 1,
                            ),
                          ),
                          child: Icon(
                            Icons.auto_awesome_rounded,
                            color: theme.green,
                            size: 20,
                          ),
                        ),
                  ),
                  SizedBox(
                    width: centerWidth,
                    child: Center(
                      child:
                          titleContent ??
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: theme.textPrimary,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              if (subtitle != null) ...[
                                const SizedBox(height: 2),
                                Text(
                                  subtitle!,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: theme.textSecondary,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ],
                          ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: actions.isEmpty
                        ? const SizedBox.shrink()
                        : Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: actions,
                          ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _MoComposerIconButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;

  const _MoComposerIconButton({
    required this.icon,
    required this.tooltip,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    return Padding(
      padding: const EdgeInsets.only(left: 4, right: 4, bottom: 4),
      child: Tooltip(
        message: tooltip,
        child: MoBouncer(
          scaleFactor: 0.9,
          child: InkResponse(
            onTap: onPressed,
            radius: 22,
            child: SizedBox(
              width: 40,
              height: 40,
              child: Icon(icon, color: theme.textSecondary, size: 21),
            ),
          ),
        ),
      ),
    );
  }
}

class _MoComposerActionButton extends StatelessWidget {
  final VoidCallback onSend;

  const _MoComposerActionButton({required this.onSend});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    return Tooltip(
      message: 'Send message',
      child: MoBouncer(
        scaleFactor: 0.9,
        child: InkResponse(
          onTap: onSend,
          radius: 26,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            curve: Curves.easeOutCubic,
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: theme.green,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: theme.shadow.withValues(alpha: 0.2),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 140),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              child: Icon(
                Icons.send_rounded,
                key: const ValueKey<IconData>(Icons.send_rounded),
                color: theme.background,
                size: 22,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
