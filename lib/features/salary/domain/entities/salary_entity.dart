class SalaryEntity {
  final double baseSalary;
  final int totalWorkingDays;
  final int actualWorkingDays;
  final int paidLeavesTaken;
  final int unpaidLeavesTaken;
  final int halfDaysTaken;
  final int lateDays;
  final double totalDeductions;
  final double netSalary;

  const SalaryEntity({
    required this.baseSalary,
    required this.totalWorkingDays,
    required this.actualWorkingDays,
    this.paidLeavesTaken = 0,
    this.unpaidLeavesTaken = 0,
    this.halfDaysTaken = 0,
    this.lateDays = 0,
    this.totalDeductions = 0,
    required this.netSalary,
  });
}
