part of '../mo_chat.dart';

class MoChatMessageBubble extends StatelessWidget {
  final MoChatMessageItem message;
  final ValueChanged<MoTransactionPreviewItem>? onTransactionPreviewTap;

  const MoChatMessageBubble({
    super.key,
    required this.message,
    this.onTransactionPreviewTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    final alignment = message.isMine
        ? CrossAxisAlignment.end
        : CrossAxisAlignment.start;
    final bubbleColor = message.isMine ? theme.greenBackground : theme.card;
    final labelColor = message.isMine ? theme.green : theme.textSecondary;
    final borderSide = message.isMine
        ? BorderSide(color: theme.green.withValues(alpha: 0.22), width: 1)
        : theme.subtleBorder.top;

    return Column(
      crossAxisAlignment: alignment,
      children: [
        if (message.senderLabel != null || message.timeLabel != null) ...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              [
                if (message.senderLabel != null) message.senderLabel!,
                if (message.timeLabel != null) message.timeLabel!,
              ].join(' - '),
              style: TextStyle(
                color: labelColor,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 5),
        ],
        if (message.isTyping)
          Align(
            alignment: message.isMine
                ? Alignment.centerRight
                : Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              child: _MoTypingIndicator(
                text: message.text.trim().isEmpty
                    ? 'AI is thinking...'
                    : message.text.trim(),
              ),
            ),
          )
        else if (message.text.isNotEmpty)
          LayoutBuilder(
            builder: (context, constraints) {
              final availableWidth = _availableMessageWidth(
                context,
                constraints,
              );
              final maxBubbleWidth = math.max(64.0, availableWidth * 0.74);

              return Align(
                alignment: message.isMine
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minWidth: 64,
                    maxWidth: maxBubbleWidth,
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 11,
                    ),
                    decoration: BoxDecoration(
                      color: bubbleColor,
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(18),
                        topRight: const Radius.circular(18),
                        bottomLeft: Radius.circular(message.isMine ? 18 : 6),
                        bottomRight: Radius.circular(message.isMine ? 6 : 18),
                      ),
                      border: Border.fromBorderSide(borderSide),
                    ),
                    child: message.isMarkdown
                        ? MarkdownBody(
                            data: message.text,
                            selectable: false,
                            styleSheet: _markdownStyleSheet(theme),
                          )
                        : Text(
                            message.text,
                            style: TextStyle(
                              color: theme.textPrimary,
                              fontSize: 15,
                              height: 1.35,
                            ),
                          ),
                  ),
                ),
              );
            },
          ),
        if (message.actions.isNotEmpty) ...[
          const SizedBox(height: 8),
          LayoutBuilder(
            builder: (context, constraints) {
              final availableWidth = _availableMessageWidth(
                context,
                constraints,
              );
              final maxActionsWidth = math.max(220.0, availableWidth * 0.74);

              return Align(
                alignment: message.isMine
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxActionsWidth),
                  child: _MoChatMessageActions(actions: message.actions),
                ),
              );
            },
          ),
        ],
        if (message.voiceNotePath != null) ...[
          const SizedBox(height: 8),
          LayoutBuilder(
            builder: (context, constraints) {
              final availableWidth = _availableMessageWidth(
                context,
                constraints,
              );
              final maxBubbleWidth = math.max(220.0, availableWidth * 0.66);

              return Align(
                alignment: message.isMine
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxBubbleWidth),
                  child: _MoVoiceNoteBubble(
                    filePath: message.voiceNotePath!,
                    duration: message.voiceNoteDuration ?? Duration.zero,
                    isMine: message.isMine,
                  ),
                ),
              );
            },
          ),
        ],
        if (message.imagePath != null) ...[
          const SizedBox(height: 8),
          LayoutBuilder(
            builder: (context, constraints) {
              final availableWidth = _availableMessageWidth(
                context,
                constraints,
              );
              final maxBubbleWidth = math.max(220.0, availableWidth * 0.62);

              return Align(
                alignment: message.isMine
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxBubbleWidth),
                  child: _MoImageAttachmentBubble(
                    filePath: message.imagePath!,
                    fileName: message.imageName,
                    isMine: message.isMine,
                  ),
                ),
              );
            },
          ),
        ],
        if (message.effectiveTransactionPreviews.isNotEmpty) ...[
          const SizedBox(height: 8),
          LayoutBuilder(
            builder: (context, constraints) {
              final previews = message.effectiveTransactionPreviews;
              final availableWidth = _availableMessageWidth(
                context,
                constraints,
              );
              final maxCardWidth = math.max(220.0, availableWidth * 0.86);

              return Align(
                alignment: message.isMine
                    ? Alignment.centerRight
                    : Alignment.centerLeft,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxCardWidth),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (var index = 0; index < previews.length; index++) ...[
                        if (index > 0) const SizedBox(height: 8),
                        MoTransactionPreviewCard(
                          preview: previews[index],
                          onTap: onTransactionPreviewTap == null
                              ? null
                              : () => onTransactionPreviewTap!(previews[index]),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ],
    );
  }

  double _availableMessageWidth(
    BuildContext context,
    BoxConstraints constraints,
  ) {
    if (constraints.hasBoundedWidth && constraints.maxWidth >= 64) {
      return constraints.maxWidth;
    }

    return math.max(64, MediaQuery.sizeOf(context).width - 40);
  }
}

class _MoChatMessageActions extends StatelessWidget {
  final List<MoChatMessageAction> actions;

  const _MoChatMessageActions({required this.actions});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: actions
          .map((action) {
            final foreground = action.isDestructive
                ? theme.expense
                : action.isPrimary
                ? theme.background
                : theme.textPrimary;
            final background = action.isDestructive
                ? theme.expenseBackground
                : action.isPrimary
                ? theme.green
                : theme.card;
            final borderColor = action.isDestructive
                ? theme.expense.withValues(alpha: 0.3)
                : action.isPrimary
                ? theme.green.withValues(alpha: 0.3)
                : theme.subtleBorder.top.color;

            return TextButton.icon(
              onPressed: action.onPressed,
              icon: Icon(action.icon, size: 17),
              label: Text(action.label),
              style: TextButton.styleFrom(
                backgroundColor: background,
                foregroundColor: foreground,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                textStyle: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: BorderSide(color: borderColor),
                ),
              ),
            );
          })
          .toList(growable: false),
    );
  }
}

MarkdownStyleSheet _markdownStyleSheet(MoThemeColors theme) {
  final baseText = TextStyle(
    color: theme.textSecondary,
    fontSize: 15,
    height: 1.35,
  );
  final emphasizedText = baseText.copyWith(color: theme.textPrimary);

  return MarkdownStyleSheet(
    p: baseText,
    strong: emphasizedText.copyWith(fontWeight: FontWeight.w900),
    em: baseText.copyWith(color: theme.green, fontStyle: FontStyle.italic),
    h1: emphasizedText.copyWith(fontSize: 22, fontWeight: FontWeight.w900),
    h2: emphasizedText.copyWith(fontSize: 19, fontWeight: FontWeight.w900),
    h3: emphasizedText.copyWith(fontSize: 17, fontWeight: FontWeight.w900),
    blockquote: baseText.copyWith(color: theme.textSecondary),
    blockquoteDecoration: BoxDecoration(
      color: theme.cardLighter,
      borderRadius: BorderRadius.circular(8),
      border: Border(left: BorderSide(color: theme.green, width: 3)),
    ),
    code: TextStyle(
      color: theme.green,
      backgroundColor: theme.cardLighter,
      fontSize: 13,
      height: 1.35,
      fontFamily: 'monospace',
    ),
    codeblockDecoration: BoxDecoration(
      color: theme.cardLighter,
      borderRadius: BorderRadius.circular(8),
      border: theme.subtleBorder,
    ),
    tableHead: emphasizedText.copyWith(fontWeight: FontWeight.w900),
    tableBody: baseText.copyWith(fontSize: 14),
    tableBorder: TableBorder.all(
      color: theme.textSecondary.withValues(alpha: 0.24),
    ),
    tableCellsPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
    a: baseText.copyWith(
      color: theme.green,
      decoration: TextDecoration.underline,
    ),
    listBullet: baseText.copyWith(color: theme.textSecondary),
  );
}
