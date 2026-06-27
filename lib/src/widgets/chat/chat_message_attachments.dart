part of '../mo_chat.dart';

class _MoTypingIndicator extends StatefulWidget {
  final String text;

  const _MoTypingIndicator({required this.text});

  @override
  State<_MoTypingIndicator> createState() => _MoTypingIndicatorState();
}

class _MoTypingIndicatorState extends State<_MoTypingIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    final style = TextStyle(
      color: theme.textSecondary,
      fontSize: 14,
      fontWeight: FontWeight.w800,
    );

    if (MediaQuery.disableAnimationsOf(context)) {
      return Text(widget.text, style: style);
    }

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final slide = -2.0 + (_controller.value * 4.0);
        final highlight = Color.lerp(theme.textPrimary, theme.green, 0.24)!;

        return Stack(
          children: [
            Text(widget.text, style: style),
            ShaderMask(
              blendMode: BlendMode.srcIn,
              shaderCallback: (bounds) {
                return LinearGradient(
                  begin: Alignment(slide - 1, 0),
                  end: Alignment(slide + 1, 0),
                  colors: [Colors.transparent, highlight, Colors.transparent],
                  stops: const [0.40, 0.50, 0.60],
                ).createShader(bounds);
              },
              child: Text(widget.text, style: style),
            ),
          ],
        );
      },
    );
  }
}

class _MoImageAttachmentBubble extends StatelessWidget {
  final String filePath;
  final String? fileName;
  final bool isMine;

  const _MoImageAttachmentBubble({
    required this.filePath,
    required this.fileName,
    required this.isMine,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    final border = isMine
        ? Border.all(color: theme.green.withValues(alpha: 0.22))
        : theme.subtleBorder;

    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: isMine ? theme.greenBackground : theme.card,
        borderRadius: BorderRadius.circular(16),
        border: border,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: AspectRatio(
              aspectRatio: 4 / 3,
              child: Image.file(
                File(filePath),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: theme.cardLighter,
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.image_not_supported_outlined,
                      color: theme.textSecondary,
                    ),
                  );
                },
              ),
            ),
          ),
          if (fileName != null && fileName!.trim().isNotEmpty) ...[
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                fileName!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: theme.textSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _MoVoiceNoteBubble extends StatefulWidget {
  final String filePath;
  final Duration duration;
  final bool isMine;

  const _MoVoiceNoteBubble({
    required this.filePath,
    required this.duration,
    required this.isMine,
  });

  @override
  State<_MoVoiceNoteBubble> createState() => _MoVoiceNoteBubbleState();
}

class _MoVoiceNoteBubbleState extends State<_MoVoiceNoteBubble> {
  late final AudioPlayer _player;
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    _player = AudioPlayer();
    _player.onPlayerComplete.listen((_) {
      if (mounted) {
        setState(() => _isPlaying = false);
      }
    });
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Future<void> _togglePlayback() async {
    if (_isPlaying) {
      await _player.pause();
      if (mounted) {
        setState(() => _isPlaying = false);
      }
      return;
    }

    await _player.stop();
    await _player.play(DeviceFileSource(widget.filePath));
    if (mounted) {
      setState(() => _isPlaying = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    final color = widget.isMine ? theme.green : theme.textPrimary;
    final background = widget.isMine ? theme.greenBackground : theme.card;
    final border = widget.isMine
        ? Border.all(color: theme.green.withValues(alpha: 0.22))
        : theme.subtleBorder;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(18),
        border: border,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkResponse(
            onTap: _togglePlayback,
            radius: 22,
            child: SizedBox(
              width: 36,
              height: 36,
              child: Icon(
                _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                color: color,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(child: _MoStaticWaveform(color: color)),
          const SizedBox(width: 10),
          Text(
            _formatDuration(widget.duration),
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _MoStaticWaveform extends StatelessWidget {
  final Color color;

  const _MoStaticWaveform({required this.color});

  @override
  Widget build(BuildContext context) {
    const heights = [8.0, 14.0, 20.0, 12.0, 24.0, 16.0, 10.0, 18.0, 13.0];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final height in heights)
          Container(
            width: 3,
            height: height,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.62),
              borderRadius: BorderRadius.circular(999),
            ),
          ),
      ],
    );
  }
}

String _formatDuration(Duration duration) {
  final minutes = duration.inMinutes.remainder(60).toString();
  final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');

  return '$minutes:$seconds';
}
