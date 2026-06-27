part of '../mo_charts.dart';

class MoPieChart extends StatefulWidget {
  final List<PieChartSectionData> sections;
  final Duration duration;
  final Curve curve;

  const MoPieChart({
    super.key,
    required this.sections,
    this.duration = const Duration(milliseconds: 650),
    this.curve = Curves.easeOutCubic,
  });

  @override
  State<MoPieChart> createState() => _MoPieChartState();
}

class _MoPieChartState extends State<MoPieChart> {
  int touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    return AspectRatio(
      aspectRatio: 1.3,
      child: PieChart(
        PieChartData(
          pieTouchData: PieTouchData(
            touchCallback: (FlTouchEvent event, pieTouchResponse) {
              setState(() {
                if (!event.isInterestedForInteractions ||
                    pieTouchResponse == null ||
                    pieTouchResponse.touchedSection == null) {
                  touchedIndex = -1;
                  return;
                }
                touchedIndex =
                    pieTouchResponse.touchedSection!.touchedSectionIndex;
              });
            },
          ),
          sectionsSpace: 4,
          centerSpaceRadius: 50,
          sections: widget.sections.asMap().entries.map((entry) {
            final isTouched = entry.key == touchedIndex;
            final section = entry.value;
            final fontSize = isTouched ? 18.0 : 14.0;
            final radius = isTouched ? 60.0 : 50.0;

            return PieChartSectionData(
              color: section.color,
              value: section.value,
              title: section.title,
              radius: radius,
              titleStyle: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: theme.onSolid,
                shadows: [Shadow(color: theme.shadow, blurRadius: 4)],
              ),
              borderSide: BorderSide(color: theme.background, width: 2),
            );
          }).toList(),
        ),
        duration: widget.duration,
        curve: widget.curve,
      ),
    );
  }
}
