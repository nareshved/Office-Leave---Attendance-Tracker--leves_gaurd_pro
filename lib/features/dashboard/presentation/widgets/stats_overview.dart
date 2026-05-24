import 'package:flutter/material.dart';
import '../../../../core/theme/color_scheme.dart';

class StatsOverview extends StatelessWidget {
  final Map<String, int> attendanceStats;
  final Map<String, int> leaveBalance;

  const StatsOverview({
    super.key,
    required this.attendanceStats,
    required this.leaveBalance,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            context,
            'Leaves',
            '${leaveBalance['paidRemaining'] ?? 0}/12',
            'remaining',
            AppColorScheme.primaryDark,
            Icons.event_note,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            context,
            'Salary',
            '₹45,000',
            'this month',
            AppColorScheme.secondaryDark,
            Icons.currency_rupee,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String title,
    String value,
    String subtitle,
    Color color,
    IconData icon,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
