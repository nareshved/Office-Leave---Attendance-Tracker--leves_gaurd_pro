import '../../domain/entities/salary_config_entity.dart';
import '../../../../core/constants/database_constants.dart';

class SalaryConfigModel {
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

  const SalaryConfigModel({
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

  factory SalaryConfigModel.fromMap(Map<String, dynamic> map) {
    return SalaryConfigModel(
      id: map[SalaryConfigFields.id] as int?,
      monthlySalary: (map[SalaryConfigFields.monthlySalary] as num).toDouble(),
      workingDaysPerMonth: map[SalaryConfigFields.workingDaysPerMonth] as int? ?? 22,
      workingHoursPerDay: (map[SalaryConfigFields.workingHoursPerDay] as num?)?.toDouble() ?? 8.0,
      paidLeavesAllowed: map[SalaryConfigFields.paidLeavesAllowed] as int? ?? 12,
      sickLeavesAllowed: map[SalaryConfigFields.sickLeavesAllowed] as int? ?? 6,
      casualLeavesAllowed: map[SalaryConfigFields.casualLeavesAllowed] as int? ?? 6,
      unpaidLeaveDeductionRate: (map[SalaryConfigFields.unpaidLeaveDeductionRate] as num?)?.toDouble() ?? 1.0,
      halfDayDeductionRate: (map[SalaryConfigFields.halfDayDeductionRate] as num?)?.toDouble() ?? 0.5,
      currency: map[SalaryConfigFields.currency] as String? ?? 'INR',
      updatedAt: map[SalaryConfigFields.updatedAt] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) SalaryConfigFields.id: id,
      SalaryConfigFields.monthlySalary: monthlySalary,
      SalaryConfigFields.workingDaysPerMonth: workingDaysPerMonth,
      SalaryConfigFields.workingHoursPerDay: workingHoursPerDay,
      SalaryConfigFields.paidLeavesAllowed: paidLeavesAllowed,
      SalaryConfigFields.sickLeavesAllowed: sickLeavesAllowed,
      SalaryConfigFields.casualLeavesAllowed: casualLeavesAllowed,
      SalaryConfigFields.unpaidLeaveDeductionRate: unpaidLeaveDeductionRate,
      SalaryConfigFields.halfDayDeductionRate: halfDayDeductionRate,
      SalaryConfigFields.currency: currency,
      SalaryConfigFields.updatedAt: updatedAt,
    };
  }

  SalaryConfigEntity toEntity() {
    return SalaryConfigEntity(
      id: id,
      monthlySalary: monthlySalary,
      workingDaysPerMonth: workingDaysPerMonth,
      workingHoursPerDay: workingHoursPerDay,
      paidLeavesAllowed: paidLeavesAllowed,
      sickLeavesAllowed: sickLeavesAllowed,
      casualLeavesAllowed: casualLeavesAllowed,
      unpaidLeaveDeductionRate: unpaidLeaveDeductionRate,
      halfDayDeductionRate: halfDayDeductionRate,
      currency: currency,
      updatedAt: updatedAt,
    );
  }

  factory SalaryConfigModel.fromEntity(SalaryConfigEntity entity) {
    return SalaryConfigModel(
      id: entity.id,
      monthlySalary: entity.monthlySalary,
      workingDaysPerMonth: entity.workingDaysPerMonth,
      workingHoursPerDay: entity.workingHoursPerDay,
      paidLeavesAllowed: entity.paidLeavesAllowed,
      sickLeavesAllowed: entity.sickLeavesAllowed,
      casualLeavesAllowed: entity.casualLeavesAllowed,
      unpaidLeaveDeductionRate: entity.unpaidLeaveDeductionRate,
      halfDayDeductionRate: entity.halfDayDeductionRate,
      currency: entity.currency,
      updatedAt: entity.updatedAt,
    );
  }
}
