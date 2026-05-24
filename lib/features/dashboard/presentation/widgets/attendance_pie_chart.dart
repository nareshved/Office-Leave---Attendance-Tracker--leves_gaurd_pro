import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/theme/color_scheme.dart';

class AttendancePieChart extends StatelessWidget {
  final Map<String, int> stats;

  const AttendancePieChart({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    final present = stats['present'] ?? 0;
    final absent = stats['absent'] ?? 0;
    final halfDay = stats['half_day'] ?? 0;
    final wfh = stats['wfh'] ?? 0;
    final total = present + absent + halfDay + wfh;

    if (total == 0) {
      return Card(
        child: Container(
          height: 200,
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Text(
              'No data for this month',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ),
      );
    }

    final sections = <PieChartSectionData>[
      if (present > 0)
        PieChartSectionData(
          value: present.toDouble(),
          color: AppColorScheme.present,
          title: '${(present / total * 100).round()}%',
          radius: 50,
          titleStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      if (absent > 0)
        PieChartSectionData(
          value: absent.toDouble(),
          color: AppColorScheme.absent,
          title: '${(absent / total * 100).round()}%',
          radius: 50,
          titleStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      if (halfDay > 0)
        PieChartSectionData(
          value: halfDay.toDouble(),
          color: AppColorScheme.halfDay,
          title: '${(halfDay / total * 100).round()}%',
          radius: 50,
          titleStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      if (wfh > 0)
        PieChartSectionData(
          value: wfh.toDouble(),
          color: AppColorScheme.wfh,
          title: '${(wfh / total * 100).round()}%',
          radius: 50,
          titleStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Attendance Distribution',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 180,
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: PieChart(
                      PieChartData(
                        sections: sections,
                        centerSpaceRadius: 30,
                        sectionsSpace: 2,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    flex: 2,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLegend('Present', present, AppColorScheme.present),
                        const SizedBox(height: 8),
                        _buildLegend('Absent', absent, AppColorScheme.absent),
                        const SizedBox(height: 8),
                        _buildLegend('Half Day', halfDay, AppColorScheme.halfDay),
                        const SizedBox(height: 8),
                        _buildLegend('WFH', wfh, AppColorScheme.wfh),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegend(String label, int count, Color color) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(fontSize: 12),
          ),
        ),
        Text(
          '$count',
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
