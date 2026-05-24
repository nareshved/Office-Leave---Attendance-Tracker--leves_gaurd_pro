import 'package:flutter/material.dart';
import '../../../../core/theme/color_scheme.dart';
import '../../domain/entities/leave_entity.dart';

class LeaveCard extends StatelessWidget {
  final LeaveEntity leave;
  final VoidCallback? onCancel;

  const LeaveCard({super.key, required this.leave, this.onCancel});

  Color _getTypeColor() {
    switch (leave.leaveType) {
      case 'paid':
        return AppColorScheme.primaryDark;
      case 'sick':
        return AppColorScheme.secondaryDark;
      case 'casual':
        return AppColorScheme.tertiaryDark;
      case 'unpaid':
        return AppColorScheme.absent;
      case 'holiday':
        return AppColorScheme.leaveColour;
      default:
        return AppColorScheme.onSurfaceVariantDark;
    }
  }

  String _getLeaveTypeText() {
    switch (leave.leaveType) {
      case 'paid':
        return 'Paid Leave';
      case 'sick':
        return 'Sick Leave';
      case 'casual':
        return 'Casual Leave';
      case 'unpaid':
        return 'Unpaid Leave';
      case 'holiday':
        return 'Holiday';
      default:
        return leave.leaveType;
    }
  }

  Color _getStatusColor() {
    switch (leave.status) {
      case 'approved':
        return AppColorScheme.present;
      case 'pending':
        return AppColorScheme.tertiaryDark;
      case 'rejected':
        return AppColorScheme.absent;
      case 'cancelled':
        return AppColorScheme.onSurfaceVariantDark;
      default:
        return AppColorScheme.onSurfaceVariantDark;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 4,
              height: 60,
              decoration: BoxDecoration(
                color: _getTypeColor(),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _getLeaveTypeText(),
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: _getTypeColor(),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: _getStatusColor().withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          leave.status.toUpperCase(),
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: _getStatusColor(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${leave.startDate} → ${leave.endDate}',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  if (leave.reason != null && leave.reason!.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      leave.reason!,
                      style: Theme.of(context).textTheme.bodyMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            if (leave.status == 'pending' && onCancel != null)
              IconButton(
                icon: const Icon(Icons.close,
                    color: AppColorScheme.absent, size: 20),
                onPressed: onCancel,
              ),
          ],
        ),
      ),
    );
  }
}
