import 'package:flutter/material.dart';
import '../../../../core/theme/color_scheme.dart';

class UpcomingLeaves extends StatelessWidget {
  const UpcomingLeaves({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Upcoming Leaves',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text('View All'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _buildLeaveItem(
              'Christmas',
              'Dec 25',
              AppColorScheme.primaryDark,
            ),
            const SizedBox(height: 12),
            _buildLeaveItem(
              'New Year',
              'Jan 1',
              AppColorScheme.secondaryDark,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLeaveItem(String title, String date, Color color) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              date.split(' ')[0],
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ),
        Text(
          date,
          style: const TextStyle(
            color: AppColorScheme.onSurfaceVariantDark,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
