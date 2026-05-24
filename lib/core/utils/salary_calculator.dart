import '../../features/salary/domain/entities/salary_entity.dart';
import '../../features/salary/domain/entities/salary_config_entity.dart';

class SalaryCalculator {
  static SalaryEntity calculate({
    required double monthlySalary,
    required int totalWorkingDays,
    required int actualWorkingDays,
    required int paidLeavesTaken,
    required int unpaidLeavesTaken,
    required int halfDaysTaken,
    required int lateDays,
    required SalaryConfigEntity config,
  }) {
    final perDaySalary = monthlySalary / totalWorkingDays;

    final unpaidDeduction =
        unpaidLeavesTaken * perDaySalary * config.unpaidLeaveDeductionRate;
    final halfDayDeduction =
        halfDaysTaken * perDaySalary * config.halfDayDeductionRate;
    final lateDeduction = lateDays * (perDaySalary * 0.1);

    final totalDeductions = unpaidDeduction + halfDayDeduction + lateDeduction;
    final netSalary = monthlySalary - totalDeductions;

    return SalaryEntity(
      baseSalary: monthlySalary,
      totalWorkingDays: totalWorkingDays,
      actualWorkingDays: actualWorkingDays,
      paidLeavesTaken: paidLeavesTaken,
      unpaidLeavesTaken: unpaidLeavesTaken,
      halfDaysTaken: halfDaysTaken,
      lateDays: lateDays,
      totalDeductions: totalDeductions,
      netSalary: netSalary,
    );
  }

  static double calculatePerDaySalary(double monthlySalary, int workingDays) {
    return monthlySalary / workingDays;
  }

  static double calculatePerHourSalary(
      double monthlySalary, int workingDays, double hoursPerDay) {
    return calculatePerDaySalary(monthlySalary, workingDays) / hoursPerDay;
  }
}
