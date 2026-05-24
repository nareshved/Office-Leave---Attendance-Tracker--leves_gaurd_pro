import 'package:flutter_test/flutter_test.dart';
import 'package:leave_guard_pro/core/utils/leave_balance_calculator.dart';
import 'package:leave_guard_pro/features/leaves/domain/entities/leave_entity.dart';

void main() {
  group('LeaveBalanceCalculator', () {
    test('returns full balance when no leaves used', () {
      final result = LeaveBalanceCalculator.calculateBalance(
        totalPaidLeaves: 12,
        totalSickLeaves: 6,
        totalCasualLeaves: 6,
        usedLeaves: [],
      );

      expect(result['paidRemaining'], 12);
      expect(result['sickRemaining'], 6);
      expect(result['casualRemaining'], 6);
      expect(result['totalUsed'], 0);
      expect(result['unpaidTaken'], 0);
    });

    test('deducts approved paid leaves correctly', () {
      final leaves = [
        _createLeave(
          leaveType: 'paid',
          startDate: '2024-01-01',
          endDate: '2024-01-03',
          status: 'approved',
        ),
      ];

      final result = LeaveBalanceCalculator.calculateBalance(
        totalPaidLeaves: 12,
        totalSickLeaves: 6,
        totalCasualLeaves: 6,
        usedLeaves: leaves,
      );

      expect(result['paidRemaining'], 9);
      expect(result['totalUsed'], 3);
    });

    test('does not count pending leaves', () {
      final leaves = [
        _createLeave(
          leaveType: 'paid',
          startDate: '2024-01-01',
          endDate: '2024-01-05',
          status: 'pending',
        ),
      ];

      final result = LeaveBalanceCalculator.calculateBalance(
        totalPaidLeaves: 12,
        totalSickLeaves: 6,
        totalCasualLeaves: 6,
        usedLeaves: leaves,
      );

      expect(result['paidRemaining'], 12);
      expect(result['totalUsed'], 0);
    });

    test('handles half-day leaves correctly', () {
      final leaves = [
        _createLeave(
          leaveType: 'paid',
          startDate: '2024-01-01',
          endDate: '2024-01-01',
          status: 'approved',
          halfDay: 1,
        ),
      ];

      final result = LeaveBalanceCalculator.calculateBalance(
        totalPaidLeaves: 12,
        totalSickLeaves: 6,
        totalCasualLeaves: 6,
        usedLeaves: leaves,
      );

      expect(result['paidRemaining'], 12);
      expect(result['unpaidTaken'], 0);
    });

    test('does not count rejected leaves', () {
      final leaves = [
        _createLeave(
          leaveType: 'sick',
          startDate: '2024-01-01',
          endDate: '2024-01-02',
          status: 'rejected',
        ),
      ];

      final result = LeaveBalanceCalculator.calculateBalance(
        totalPaidLeaves: 12,
        totalSickLeaves: 6,
        totalCasualLeaves: 6,
        usedLeaves: leaves,
      );

      expect(result['sickRemaining'], 6);
      expect(result['totalUsed'], 0);
    });

    test('tracks unpaid leaves separately', () {
      final leaves = [
        _createLeave(
          leaveType: 'unpaid',
          startDate: '2024-01-01',
          endDate: '2024-01-01',
          status: 'approved',
        ),
      ];

      final result = LeaveBalanceCalculator.calculateBalance(
        totalPaidLeaves: 12,
        totalSickLeaves: 6,
        totalCasualLeaves: 6,
        usedLeaves: leaves,
      );

      expect(result['unpaidTaken'], 1);
      expect(result['totalUsed'], 1);
      expect(result['paidRemaining'], 12);
    });

    test('handles multiple leave types together', () {
      final leaves = [
        _createLeave(
          leaveType: 'paid',
          startDate: '2024-01-01',
          endDate: '2024-01-03',
          status: 'approved',
        ),
        _createLeave(
          leaveType: 'sick',
          startDate: '2024-02-01',
          endDate: '2024-02-01',
          status: 'approved',
        ),
        _createLeave(
          leaveType: 'casual',
          startDate: '2024-03-01',
          endDate: '2024-03-02',
          status: 'approved',
        ),
        _createLeave(
          leaveType: 'unpaid',
          startDate: '2024-04-01',
          endDate: '2024-04-01',
          status: 'approved',
        ),
      ];

      final result = LeaveBalanceCalculator.calculateBalance(
        totalPaidLeaves: 12,
        totalSickLeaves: 6,
        totalCasualLeaves: 6,
        usedLeaves: leaves,
      );

      expect(result['paidRemaining'], 9);
      expect(result['sickRemaining'], 5);
      expect(result['casualRemaining'], 4);
      expect(result['unpaidTaken'], 1);
      expect(result['totalUsed'], 7);
    });
  });
}

LeaveEntity _createLeave({
  required String leaveType,
  required String startDate,
  required String endDate,
  required String status,
  int halfDay = 0,
}) {
  return LeaveEntity(
    startDate: startDate,
    endDate: endDate,
    leaveType: leaveType,
    status: status,
    halfDay: halfDay,
    createdAt: '2024-01-01T00:00:00',
    updatedAt: '2024-01-01T00:00:00',
  );
}
