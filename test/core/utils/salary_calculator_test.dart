import 'package:flutter_test/flutter_test.dart';
import 'package:leave_guard_pro/core/utils/salary_calculator.dart';
import 'package:leave_guard_pro/features/salary/domain/entities/salary_config_entity.dart';

void main() {
  group('SalaryCalculator', () {
    const config = SalaryConfigEntity(
      monthlySalary: 50000,
      workingDaysPerMonth: 22,
      workingHoursPerDay: 8,
      paidLeavesAllowed: 12,
      sickLeavesAllowed: 6,
      casualLeavesAllowed: 6,
      unpaidLeaveDeductionRate: 1.0,
      halfDayDeductionRate: 0.5,
      currency: 'INR',
      updatedAt: '2024-01-01',
    );

    test('calculates net salary with no deductions', () {
      final result = SalaryCalculator.calculate(
        monthlySalary: 50000,
        totalWorkingDays: 22,
        actualWorkingDays: 22,
        paidLeavesTaken: 0,
        unpaidLeavesTaken: 0,
        halfDaysTaken: 0,
        lateDays: 0,
        config: config,
      );

      expect(result.baseSalary, 50000);
      expect(result.netSalary, 50000);
      expect(result.totalDeductions, 0);
    });

    test('calculates deduction for unpaid leaves', () {
      final result = SalaryCalculator.calculate(
        monthlySalary: 50000,
        totalWorkingDays: 22,
        actualWorkingDays: 20,
        paidLeavesTaken: 0,
        unpaidLeavesTaken: 2,
        halfDaysTaken: 0,
        lateDays: 0,
        config: config,
      );

      final perDaySalary = 50000 / 22;
      expect(result.netSalary, 50000 - (2 * perDaySalary));
      expect(result.totalDeductions, 2 * perDaySalary);
    });

    test('calculates deduction for half days', () {
      final result = SalaryCalculator.calculate(
        monthlySalary: 50000,
        totalWorkingDays: 22,
        actualWorkingDays: 22,
        paidLeavesTaken: 0,
        unpaidLeavesTaken: 0,
        halfDaysTaken: 2,
        lateDays: 0,
        config: config,
      );

      final perDaySalary = 50000 / 22;
      expect(result.totalDeductions, 2 * perDaySalary * 0.5);
      expect(result.netSalary, 50000 - result.totalDeductions);
    });

    test('calculates all deductions combined', () {
      final result = SalaryCalculator.calculate(
        monthlySalary: 50000,
        totalWorkingDays: 22,
        actualWorkingDays: 18,
        paidLeavesTaken: 2,
        unpaidLeavesTaken: 2,
        halfDaysTaken: 1,
        lateDays: 2,
        config: config,
      );

      final perDaySalary = 50000 / 22;
      final expectedDeductions = (2 * perDaySalary) +
          (1 * perDaySalary * 0.5) +
          (2 * perDaySalary * 0.1);

      expect(result.totalDeductions, expectedDeductions);
      expect(result.netSalary, 50000 - expectedDeductions);
    });

    test('handles zero base salary', () {
      final result = SalaryCalculator.calculate(
        monthlySalary: 0,
        totalWorkingDays: 22,
        actualWorkingDays: 0,
        paidLeavesTaken: 0,
        unpaidLeavesTaken: 0,
        halfDaysTaken: 0,
        lateDays: 0,
        config: config,
      );

      expect(result.baseSalary, 0);
      expect(result.netSalary, 0);
      expect(result.totalDeductions, 0);
    });
  });
}
