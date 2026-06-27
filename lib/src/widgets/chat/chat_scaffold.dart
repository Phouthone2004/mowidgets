part of '../mo_chat.dart';

class MoChatScaffold extends StatelessWidget {
  final String title;
  final String? subtitle;
  final List<MoChatMessageItem> messages;
  final ValueChanged<String> onSendMessage;
  final VoidCallback? onAttachFile;
  final VoidCallback? onOpenCamera;
  final VoidCallback? onVoiceInput;
  final ScrollController? scrollController;
  final List<Widget> actions;
  final Widget? leading;
  final Widget? titleContent;
  final Widget? drawer;
  final Widget? endDrawer;
  final Widget? composerAction;
  final Widget? emptyContent;
  final Widget? navigationBar;
  final bool embedded;
  final bool showTopBar;
  final String composerHintText;
  final ValueChanged<String>? onComposerTextChanged;
  final ValueChanged<MoTransactionPreviewItem>? onTransactionPreviewTap;

  const MoChatScaffold({
    super.key,
    required this.title,
    required this.messages,
    required this.onSendMessage,
    this.subtitle,
    this.onAttachFile,
    this.onOpenCamera,
    this.onVoiceInput,
    this.scrollController,
    this.actions = const [],
    this.leading,
    this.titleContent,
    this.drawer,
    this.endDrawer,
    this.composerAction,
    this.emptyContent,
    this.navigationBar,
    this.embedded = false,
    this.showTopBar = true,
    this.composerHintText = 'Type a message',
    this.onComposerTextChanged,
    this.onTransactionPreviewTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    final keyboardVisible = MediaQuery.viewInsetsOf(context).bottom > 0;
    final hasNavigationBar = navigationBar != null && !keyboardVisible;
    final shellNavigationClearance = embedded && !keyboardVisible ? 88.0 : 0.0;
    final keyboardClearance = embedded
        ? MediaQuery.viewInsetsOf(context).bottom
        : 0.0;
    final bottomListPadding =
        (hasNavigationBar ? 252.0 : 172.0) + shellNavigationClearance;
    final topListPadding = showTopBar ? 88.0 : 16.0;

    final content = Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 920),
        child: Stack(
          children: [
            Positioned.fill(
              key: const ValueKey<String>('mo-chat-message-list'),
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
                child: messages.isEmpty
                    ? const SizedBox.expand()
                    : ListView.builder(
                        controller: scrollController,
                        padding: EdgeInsets.fromLTRB(
                          20,
                          topListPadding,
                          20,
                          bottomListPadding,
                        ),
                        itemCount: messages.length,
                        itemBuilder: (context, index) {
                          final message = messages[index];

                          return Padding(
                            padding: EdgeInsets.only(top: index == 0 ? 0 : 10),
                            child: MoChatMessageBubble(
                              message: message,
                              onTransactionPreviewTap: onTransactionPreviewTap,
                            ),
                          );
                        },
                      ),
              ),
            ),
            if (messages.isEmpty && emptyContent != null)
              Positioned.fill(
                key: const ValueKey<String>('mo-chat-empty-content'),
                child: RepaintBoundary(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      20,
                      topListPadding,
                      20,
                      bottomListPadding,
                    ),
                    child: emptyContent!,
                  ),
                ),
              ),
            if (showTopBar)
              Positioned(
                key: const ValueKey<String>('mo-chat-top-bar'),
                left: 0,
                top: 0,
                right: 0,
                child: _MoChatTopBar(
                  title: title,
                  subtitle: subtitle,
                  actions: actions,
                  leading: leading,
                  titleContent: titleContent,
                ),
              ),
            if (hasNavigationBar)
              Positioned(
                key: const ValueKey<String>('mo-chat-navigation-bar'),
                left: 0,
                right: 0,
                bottom: 96,
                child: navigationBar!,
              ),
            Positioned(
              key: const ValueKey<String>('mo-chat-composer'),
              left: 0,
              right: 0,
              bottom: shellNavigationClearance + keyboardClearance,
              child: MoChatComposer(
                onSendMessage: onSendMessage,
                onAttachFile: onAttachFile,
                onOpenCamera: onOpenCamera,
                onVoiceInput: onVoiceInput,
                hintText: composerHintText,
                actionAbovePrimary: composerAction,
                onTextChanged: onComposerTextChanged,
              ),
            ),
          ],
        ),
      ),
    );

    if (embedded) {
      return content;
    }

    return Scaffold(
      backgroundColor: theme.background,
      resizeToAvoidBottomInset: true,
      drawer: drawer,
      endDrawer: endDrawer,
      body: SafeArea(child: content),
    );
  }
}
