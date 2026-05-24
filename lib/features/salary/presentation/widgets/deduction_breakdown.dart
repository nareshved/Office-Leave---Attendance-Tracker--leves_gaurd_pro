import 'package:flutter/material.dart';
import '../../../../core/theme/color_scheme.dart';

class DeductionBreakdown extends StatelessWidget {
  final int unpaidLeavesTaken;
  final int halfDaysTaken;
  final int lateDays;
  final double totalDeductions;

  const DeductionBreakdown({
    super.key,
    required this.unpaidLeavesTaken,
    required this.halfDaysTaken,
    required this.lateDays,
    required this.totalDeductions,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Deduction Breakdown',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            if (unpaidLeavesTaken > 0)
              _buildDeductionRow(
                'Unpaid Leaves',
                unpaidLeavesTaken.toString(),
                AppColorScheme.absent,
              ),
            if (halfDaysTaken > 0)
              _buildDeductionRow(
                'Half Days',
                halfDaysTaken.toString(),
                AppColorScheme.halfDay,
              ),
            if (lateDays > 0)
              _buildDeductionRow(
                'Late Days',
                lateDays.toString(),
                AppColorScheme.tertiaryDark,
              ),
            if (unpaidLeavesTaken == 0 && halfDaysTaken == 0 && lateDays == 0)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: AppColorScheme.present,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'No deductions this month',
                      style: TextStyle(color: AppColorScheme.present),
                    ),
                  ],
                ),
              ),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total Deductions',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  '-${totalDeductions.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColorScheme.absent,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDeductionRow(String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Text(label),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
