import 'package:flutter/material.dart';
import '../../../../core/theme/color_scheme.dart';
import '../../domain/entities/salary_entity.dart';

class SalaryCard extends StatelessWidget {
  final SalaryEntity salary;
  final String currency;

  const SalaryCard({
    super.key,
    required this.salary,
    this.currency = 'INR',
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Net Salary',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              '$currency ${salary.netSalary.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: AppColorScheme.primaryDark,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildInfoItem(
                  'Base',
                  '$currency ${salary.baseSalary.toStringAsFixed(0)}',
                ),
                _buildInfoItem(
                  'Deductions',
                  '-$currency ${salary.totalDeductions.toStringAsFixed(0)}',
                ),
                _buildInfoItem(
                  'Working Days',
                  '${salary.actualWorkingDays}/${salary.totalWorkingDays}',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColorScheme.onSurfaceDark,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColorScheme.onSurfaceVariantDark,
          ),
        ),
      ],
    );
  }
}
