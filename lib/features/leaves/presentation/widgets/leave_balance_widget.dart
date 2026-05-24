import 'package:flutter/material.dart';
import '../../../../core/theme/color_scheme.dart';

class LeaveBalanceWidget extends StatelessWidget {
  final Map<String, int> balance;

  const LeaveBalanceWidget({super.key, required this.balance});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Leave Balance',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildBalanceItem(
                    context,
                    'Paid',
                    balance['paidRemaining'] ?? 0,
                    AppColorScheme.primaryDark,
                  ),
                ),
                Expanded(
                  child: _buildBalanceItem(
                    context,
                    'Sick',
                    balance['sickRemaining'] ?? 0,
                    AppColorScheme.secondaryDark,
                  ),
                ),
                Expanded(
                  child: _buildBalanceItem(
                    context,
                    'Casual',
                    balance['casualRemaining'] ?? 0,
                    AppColorScheme.tertiaryDark,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBalanceItem(
    BuildContext context,
    String label,
    int count,
    Color color,
  ) {
    return Column(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              '$count',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}
