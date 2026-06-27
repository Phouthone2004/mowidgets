part of '../mo_charts.dart';

class MoBreakdownProgressTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final String percentageLabel;
  final double progress;
  final Color accentColor;

  const MoBreakdownProgressTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    required this.percentageLabel,
    required this.progress,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    final clampedProgress = progress.clamp(0.0, 1.0).toDouble();
    final trackColor = Color.lerp(theme.card, theme.textSecondary, 0.10)!;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: theme.cardLighter,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: accentColor.withValues(alpha: 0.38)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.14),
              shape: BoxShape.circle,
              border: Border.all(color: accentColor.withValues(alpha: 0.24)),
            ),
            child: Icon(icon, color: accentColor, size: 21),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: theme.textPrimary,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    if (subtitle != null && subtitle!.trim().isNotEmpty) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: accentColor.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          subtitle!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: accentColor,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: SizedBox(
                    height: 7,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final trackWidth = constraints.maxWidth.isFinite
                            ? constraints.maxWidth
                            : 0.0;
                        final rawFillWidth = trackWidth * clampedProgress;
                        final fillWidth =
                            clampedProgress <= 0 || trackWidth <= 0
                            ? 0.0
                            : rawFillWidth.clamp(4.0, trackWidth).toDouble();

                        return Stack(
                          fit: StackFit.expand,
                          children: [
                            ColoredBox(color: trackColor),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 450),
                                curve: Curves.easeOutCubic,
                                width: fillWidth,
                                height: double.infinity,
                                decoration: BoxDecoration(
                                  color: accentColor,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Text(
            percentageLabel,
            style: TextStyle(
              color: theme.textPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

BarChartRodData _doubleBarRod({
  required double value,
  required double maxY,
  required Color color,
  required Color backgroundColor,
  required double width,
}) {
  return BarChartRodData(
    toY: value,
    gradient: LinearGradient(
      colors: [color, Color.lerp(color, Colors.white, 0.2)!],
      begin: Alignment.bottomCenter,
      end: Alignment.topCenter,
    ),
    width: width,
    borderRadius: BorderRadius.circular(_responsiveRodRadius(width)),
    backDrawRodData: BackgroundBarChartRodData(
      show: true,
      toY: maxY,
      color: backgroundColor,
    ),
  );
}

double _responsiveRodWidth({
  required double slotWidth,
  required int rodsPerGroup,
  required double maxWidth,
}) {
  if (slotWidth <= 0 || slotWidth.isInfinite || slotWidth.isNaN) {
    return maxWidth;
  }

  final gapBudget = rodsPerGroup == 1 ? 4.0 : 6.0;
  final available = math.max(2.0, slotWidth - gapBudget);

  return (available / rodsPerGroup).clamp(3.0, maxWidth).toDouble();
}

double _responsiveRodRadius(double width) {
  return math.max(2.0, math.min(6.0, width / 2));
}

Widget _bottomTitle({
  required double value,
  required List<String>? labels,
  required int interval,
  required MoThemeColors theme,
}) {
  if (labels == null) {
    return const SizedBox.shrink();
  }

  final index = value.toInt();
  if (index < 0 || index >= labels.length) {
    return const SizedBox.shrink();
  }

  if (index % interval != 0 && index != labels.length - 1) {
    return const SizedBox.shrink();
  }

  return Padding(
    padding: const EdgeInsets.only(top: 12),
    child: Text(
      labels[index],
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: theme.textSecondary,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
    ),
  );
}
