import '../../domain/entities/salary_entity.dart';
import '../../../../core/constants/database_constants.dart';

class SalaryModel {
  final int? id;
  final String monthYear;
  final double baseSalary;
  final int totalWorkingDays;
  final int actualWorkingDays;
  final int paidLeavesTaken;
  final int unpaidLeavesTaken;
  final int halfDaysTaken;
  final int lateDays;
  final double totalDeductions;
  final double netSalary;
  final String calculatedAt;

  const SalaryModel({
    this.id,
    required this.monthYear,
    required this.baseSalary,
    required this.totalWorkingDays,
    required this.actualWorkingDays,
    this.paidLeavesTaken = 0,
    this.unpaidLeavesTaken = 0,
    this.halfDaysTaken = 0,
    this.lateDays = 0,
    this.totalDeductions = 0,
    required this.netSalary,
    required this.calculatedAt,
  });

  factory SalaryModel.fromMap(Map<String, dynamic> map) {
    return SalaryModel(
      id: map[SalaryRecordsFields.id] as int?,
      monthYear: map[SalaryRecordsFields.monthYear] as String,
      baseSalary: (map[SalaryRecordsFields.baseSalary] as num).toDouble(),
      totalWorkingDays: map[SalaryRecordsFields.totalWorkingDays] as int,
      actualWorkingDays: map[SalaryRecordsFields.actualWorkingDays] as int,
      paidLeavesTaken: map[SalaryRecordsFields.paidLeavesTaken] as int? ?? 0,
      unpaidLeavesTaken: map[SalaryRecordsFields.unpaidLeavesTaken] as int? ?? 0,
      halfDaysTaken: map[SalaryRecordsFields.halfDaysTaken] as int? ?? 0,
      lateDays: map[SalaryRecordsFields.lateDays] as int? ?? 0,
      totalDeductions: (map[SalaryRecordsFields.totalDeductions] as num?)?.toDouble() ?? 0,
      netSalary: (map[SalaryRecordsFields.netSalary] as num).toDouble(),
      calculatedAt: map[SalaryRecordsFields.calculatedAt] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) SalaryRecordsFields.id: id,
      SalaryRecordsFields.monthYear: monthYear,
      SalaryRecordsFields.baseSalary: baseSalary,
      SalaryRecordsFields.totalWorkingDays: totalWorkingDays,
      SalaryRecordsFields.actualWorkingDays: actualWorkingDays,
      SalaryRecordsFields.paidLeavesTaken: paidLeavesTaken,
      SalaryRecordsFields.unpaidLeavesTaken: unpaidLeavesTaken,
      SalaryRecordsFields.halfDaysTaken: halfDaysTaken,
      SalaryRecordsFields.lateDays: lateDays,
      SalaryRecordsFields.totalDeductions: totalDeductions,
      SalaryRecordsFields.netSalary: netSalary,
      SalaryRecordsFields.calculatedAt: calculatedAt,
    };
  }

  SalaryEntity toEntity() {
    return SalaryEntity(
      baseSalary: baseSalary,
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
}
