import '../../features/leaves/domain/entities/leave_entity.dart';

class LeaveBalanceCalculator {
  static Map<String, int> calculateBalance({
    required int totalPaidLeaves,
    required int totalSickLeaves,
    required int totalCasualLeaves,
    required List<LeaveEntity> usedLeaves,
  }) {
    int usedPaid = 0, usedSick = 0, usedCasual = 0, usedUnpaid = 0;

    for (final leave in usedLeaves) {
      if (leave.status == 'approved') {
        final days = leave.halfDay != 0
            ? 0
            : DateTime.parse(leave.endDate)
                    .difference(DateTime.parse(leave.startDate))
                    .inDays +
                1;

        switch (leave.leaveType) {
          case 'paid':
            usedPaid += days;
            break;
          case 'sick':
            usedSick += days;
            break;
          case 'casual':
            usedCasual += days;
            break;
          case 'unpaid':
            usedUnpaid += days;
            break;
        }
      }
    }

    return {
      'paidRemaining': totalPaidLeaves - usedPaid,
      'sickRemaining': totalSickLeaves - usedSick,
      'casualRemaining': totalCasualLeaves - usedCasual,
      'totalUsed': usedPaid + usedSick + usedCasual + usedUnpaid,
      'unpaidTaken': usedUnpaid,
    };
  }
}
