part of '../mo_chat.dart';

class MoChatMessageItem {
  final String id;
  final String text;
  final bool isMine;
  final String? senderLabel;
  final String? timeLabel;
  final String? voiceNotePath;
  final Duration? voiceNoteDuration;
  final String? imagePath;
  final String? imageName;
  final MoTransactionPreviewItem? transactionPreview;
  final List<MoTransactionPreviewItem> transactionPreviews;
  final List<MoChatMessageAction> actions;
  final bool isMarkdown;
  final bool isTyping;

  const MoChatMessageItem({
    required this.id,
    required this.text,
    required this.isMine,
    this.senderLabel,
    this.timeLabel,
    this.voiceNotePath,
    this.voiceNoteDuration,
    this.imagePath,
    this.imageName,
    this.transactionPreview,
    this.transactionPreviews = const [],
    this.actions = const [],
    this.isMarkdown = false,
    this.isTyping = false,
  });

  List<MoTransactionPreviewItem> get effectiveTransactionPreviews {
    if (transactionPreviews.isNotEmpty) {
      return transactionPreviews;
    }

    return [if (transactionPreview != null) transactionPreview!];
  }
}

class MoChatMessageAction {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final bool isPrimary;
  final bool isDestructive;

  const MoChatMessageAction({
    required this.label,
    required this.icon,
    required this.onPressed,
    this.isPrimary = false,
    this.isDestructive = false,
  });
}

class MoTransactionPreviewItem {
  final String? transactionId;
  final String iconKey;
  final IconData? icon;
  final String title;
  final String note;
  final String category;
  final String amountLabel;
  final String currency;
  final String timeLabel;

  const MoTransactionPreviewItem({
    this.transactionId,
    required this.iconKey,
    this.icon,
    required this.title,
    required this.note,
    required this.category,
    required this.amountLabel,
    required this.currency,
    required this.timeLabel,
  });
}
