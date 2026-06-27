part of '../mo_charts.dart';

class MoBarChart extends StatelessWidget {
  final List<double> values;
  final List<String>? labels;
  final int? labelInterval;
  final Duration duration;
  final Curve curve;

  const MoBarChart({
    super.key,
    required this.values,
    this.labels,
    this.labelInterval,
    this.duration = const Duration(milliseconds: 650),
    this.curve = Curves.easeOutCubic,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    final maxValue = values.fold<double>(0, math.max);
    final maxY = math.max(1.0, maxValue * 1.2);
    final effectiveLabelInterval =
        labelInterval ?? math.max(1, (values.length / 6).ceil());

    return AspectRatio(
      aspectRatio: 1.7,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final slotWidth = values.isEmpty
              ? constraints.maxWidth
              : constraints.maxWidth / values.length;
          final rodWidth = _responsiveRodWidth(
            slotWidth: slotWidth,
            rodsPerGroup: 1,
            maxWidth: 20,
          );

          return BarChart(
            BarChartData(
              maxY: maxY,
              alignment: BarChartAlignment.spaceAround,
              borderData: FlBorderData(show: false),
              gridData: FlGridData(
                show: true,
                drawVerticalLine: false,
                getDrawingHorizontalLine: (value) => FlLine(
                  color: theme.gridLine,
                  strokeWidth: 1,
                  dashArray: [5, 5],
                ),
              ),
              titlesData: FlTitlesData(
                leftTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                rightTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                topTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: labels != null,
                    reservedSize: 32,
                    getTitlesWidget: (value, meta) {
                      return _bottomTitle(
                        value: value,
                        labels: labels,
                        interval: effectiveLabelInterval,
                        theme: theme,
                      );
                    },
                  ),
                ),
              ),
              barGroups: List.generate(
                values.length,
                (index) => BarChartGroupData(
                  x: index,
                  barRods: [
                    BarChartRodData(
                      toY: values[index],
                      gradient: LinearGradient(
                        colors: [
                          theme.green,
                          Color.lerp(theme.green, Colors.white, 0.2)!,
                        ],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                      width: rodWidth,
                      borderRadius: BorderRadius.circular(
                        _responsiveRodRadius(rodWidth),
                      ),
                      backDrawRodData: BackgroundBarChartRodData(
                        show: true,
                        toY: maxY,
                        color: theme.cardLighter,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            duration: duration,
            curve: curve,
          );
        },
      ),
    );
  }
}

class MoDoubleBarChart extends StatelessWidget {
  final List<double> values1;
  final List<double> values2;
  final List<String>? labels;
  final int? labelInterval;
  final Duration duration;
  final Curve curve;

  const MoDoubleBarChart({
    super.key,
    required this.values1,
    required this.values2,
    this.labels,
    this.labelInterval,
    this.duration = const Duration(milliseconds: 650),
    this.curve = Curves.easeOutCubic,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    final length = math.max(values1.length, values2.length);
    final max1 = values1.fold<double>(0, math.max);
    final max2 = values2.fold<double>(0, math.max);
    final maxY = math.max(1.0, math.max(max1, max2) * 1.2);
    final effectiveLabelInterval =
        labelInterval ?? math.max(1, (length / 6).ceil());

    return AspectRatio(
      aspectRatio: 1.7,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final slotWidth = length == 0
              ? constraints.maxWidth
              : constraints.maxWidth / length;
          final rodWidth = _responsiveRodWidth(
            slotWidth: slotWidth,
            rodsPerGroup: 2,
            maxWidth: 12,
          );
          final barsSpace = rodWidth <= 4 ? 1.0 : math.min(4.0, rodWidth * 0.4);

          return BarChart(
            BarChartData(
              maxY: maxY,
              alignment: BarChartAlignment.spaceAround,
              borderData: FlBorderData(show: false),
              gridData: FlGridData(
                show: true,
                drawVerticalLine: false,
                getDrawingHorizontalLine: (value) => FlLine(
                  color: theme.gridLine,
                  strokeWidth: 1,
                  dashArray: [5, 5],
                ),
              ),
              titlesData: FlTitlesData(
                leftTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                rightTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                topTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: labels != null,
                    reservedSize: 32,
                    getTitlesWidget: (value, meta) {
                      return _bottomTitle(
                        value: value,
                        labels: labels,
                        interval: effectiveLabelInterval,
                        theme: theme,
                      );
                    },
                  ),
                ),
              ),
              barGroups: List.generate(length, (index) {
                final value1 = index < values1.length ? values1[index] : 0.0;
                final value2 = index < values2.length ? values2[index] : 0.0;

                return BarChartGroupData(
                  x: index,
                  barsSpace: barsSpace,
                  barRods: [
                    _doubleBarRod(
                      value: value1,
                      maxY: maxY,
                      color: theme.income,
                      backgroundColor: theme.cardLighter,
                      width: rodWidth,
                    ),
                    _doubleBarRod(
                      value: value2,
                      maxY: maxY,
                      color: theme.expense,
                      backgroundColor: theme.cardLighter,
                      width: rodWidth,
                    ),
                  ],
                );
              }),
            ),
            duration: duration,
            curve: curve,
          );
        },
      ),
    );
  }
}
