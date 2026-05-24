class SalaryConfigEntity {
  final int? id;
  final double monthlySalary;
  final int workingDaysPerMonth;
  final double workingHoursPerDay;
  final int paidLeavesAllowed;
  final int sickLeavesAllowed;
  final int casualLeavesAllowed;
  final double unpaidLeaveDeductionRate;
  final double halfDayDeductionRate;
  final String currency;
  final String updatedAt;

  const SalaryConfigEntity({
    this.id,
    required this.monthlySalary,
    this.workingDaysPerMonth = 22,
    this.workingHoursPerDay = 8.0,
    this.paidLeavesAllowed = 12,
    this.sickLeavesAllowed = 6,
    this.casualLeavesAllowed = 6,
    this.unpaidLeaveDeductionRate = 1.0,
    this.halfDayDeductionRate = 0.5,
    this.currency = 'INR',
    required this.updatedAt,
  });

  SalaryConfigEntity copyWith({
    int? id,
    double? monthlySalary,
    int? workingDaysPerMonth,
    double? workingHoursPerDay,
    int? paidLeavesAllowed,
    int? sickLeavesAllowed,
    int? casualLeavesAllowed,
    double? unpaidLeaveDeductionRate,
    double? halfDayDeductionRate,
    String? currency,
    String? updatedAt,
  }) {
    return SalaryConfigEntity(
      id: id ?? this.id,
      monthlySalary: monthlySalary ?? this.monthlySalary,
      workingDaysPerMonth: workingDaysPerMonth ?? this.workingDaysPerMonth,
      workingHoursPerDay: workingHoursPerDay ?? this.workingHoursPerDay,
      paidLeavesAllowed: paidLeavesAllowed ?? this.paidLeavesAllowed,
      sickLeavesAllowed: sickLeavesAllowed ?? this.sickLeavesAllowed,
      casualLeavesAllowed: casualLeavesAllowed ?? this.casualLeavesAllowed,
      unpaidLeaveDeductionRate:
          unpaidLeaveDeductionRate ?? this.unpaidLeaveDeductionRate,
      halfDayDeductionRate: halfDayDeductionRate ?? this.halfDayDeductionRate,
      currency: currency ?? this.currency,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
