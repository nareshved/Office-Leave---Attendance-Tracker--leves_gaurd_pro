import 'package:flutter/material.dart';
import '../../../../core/theme/color_scheme.dart';
import '../../domain/entities/attendance_entity.dart';

class AttendanceCard extends StatelessWidget {
  final AttendanceEntity? attendance;

  const AttendanceCard({super.key, this.attendance});

  Color _getStatusColor() {
    if (attendance == null) return AppColorScheme.onSurfaceVariantDark;
    switch (attendance!.status) {
      case 'present':
        return AppColorScheme.present;
      case 'absent':
        return AppColorScheme.absent;
      case 'half_day':
        return AppColorScheme.halfDay;
      case 'wfh':
        return AppColorScheme.wfh;
      default:
        return AppColorScheme.onSurfaceVariantDark;
    }
  }

  String _getStatusText() {
    if (attendance == null) return 'Not Marked';
    switch (attendance!.status) {
      case 'present':
        return 'Present';
      case 'absent':
        return 'Absent';
      case 'half_day':
        return 'Half Day';
      case 'wfh':
        return 'Work From Home';
      default:
        return attendance!.status;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Today's Status",
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: _getStatusColor().withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _getStatusText(),
                    style: TextStyle(
                      color: _getStatusColor(),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (attendance != null) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildTimeColumn(
                    context,
                    'Entry',
                    attendance!.entryTime ?? '--:--',
                    Icons.login,
                  ),
                  Container(
                    height: 40,
                    width: 1,
                    color: AppColorScheme.onSurfaceVariantDark.withValues(alpha: 0.3),
                  ),
                  _buildTimeColumn(
                    context,
                    'Exit',
                    attendance!.exitTime ?? '--:--',
                    Icons.logout,
                  ),
                  Container(
                    height: 40,
                    width: 1,
                    color: AppColorScheme.onSurfaceVariantDark.withValues(alpha: 0.3),
                  ),
                  _buildTimeColumn(
                    context,
                    'Hours',
                    attendance!.totalHours != null
                        ? '${attendance!.totalHours!.toStringAsFixed(1)}h'
                        : '--',
                    Icons.timer_outlined,
                  ),
                ],
              ),
            ] else ...[
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Column(
                  children: [
                    Icon(
                      Icons.touch_app,
                      size: 48,
                      color: AppColorScheme.onSurfaceVariantDark.withValues(alpha: 0.5),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Tap ENTRY to start tracking',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTimeColumn(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) {
    return Column(
      children: [
        Icon(icon, size: 20, color: AppColorScheme.onSurfaceVariantDark),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColorScheme.onSurfaceDark,
          ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}
