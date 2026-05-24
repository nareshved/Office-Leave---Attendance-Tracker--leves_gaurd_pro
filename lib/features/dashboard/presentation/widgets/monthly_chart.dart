import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/theme/color_scheme.dart';

class MonthlyChart extends StatelessWidget {
  final Map<String, int> stats;

  const MonthlyChart({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    final present = (stats['present'] ?? 0).toDouble();
    final absent = (stats['absent'] ?? 0).toDouble();
    final halfDay = (stats['half_day'] ?? 0).toDouble();
    final wfh = (stats['wfh'] ?? 0).toDouble();

    final total = present + absent + halfDay + wfh;

    if (total == 0) {
      return Card(
        child: Container(
          height: 200,
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Text(
              'No attendance data for this month',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ),
      );
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Monthly Attendance',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 160,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: total,
                  barTouchData: BarTouchData(
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        return BarTooltipItem(
                          '${rod.toY.toInt()} days',
                          const TextStyle(color: Colors.white),
                        );
                      },
                    ),
                  ),
                  titlesData: FlTitlesData(
                    show: true,
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          switch (value.toInt()) {
                            case 0:
                              return const Text('Present',
                                  style: TextStyle(fontSize: 10, color: AppColorScheme.onSurfaceVariantDark));
                            case 1:
                              return const Text('Absent',
                                  style: TextStyle(fontSize: 10, color: AppColorScheme.onSurfaceVariantDark));
                            case 2:
                              return const Text('Half',
                                  style: TextStyle(fontSize: 10, color: AppColorScheme.onSurfaceVariantDark));
                            case 3:
                              return const Text('WFH',
                                  style: TextStyle(fontSize: 10, color: AppColorScheme.onSurfaceVariantDark));
                            default:
                              return const SizedBox.shrink();
                          }
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: total > 0 ? (total / 4).ceilToDouble() : 5,
                    getDrawingHorizontalLine: (value) {
                      return FlLine(
                        color: AppColorScheme.onSurfaceVariantDark.withValues(alpha: 0.2),
                        strokeWidth: 1,
                      );
                    },
                  ),
                  barGroups: [
                    _buildBarGroup(0, present, AppColorScheme.present),
                    _buildBarGroup(1, absent, AppColorScheme.absent),
                    _buildBarGroup(2, halfDay, AppColorScheme.halfDay),
                    _buildBarGroup(3, wfh, AppColorScheme.wfh),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  BarChartGroupData _buildBarGroup(int x, double y, Color color) {
    return BarChartGroupData(x: x, barRods: [
      BarChartRodData(
        toY: y,
        color: color,
        width: 20,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(6),
          topRight: Radius.circular(6),
        ),
      ),
    ]);
  }
}
