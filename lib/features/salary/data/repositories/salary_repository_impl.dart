import 'package:sqflite/sqflite.dart';
import '../../../../core/constants/database_constants.dart';
import '../../../../core/database/database_helper.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/utils/salary_calculator.dart';
import '../../domain/entities/salary_entity.dart';
import '../../domain/entities/salary_config_entity.dart';
import '../../domain/repositories/salary_repository.dart';
import '../models/salary_config_model.dart';
import '../models/salary_model.dart';

class SalaryRepositoryImpl implements SalaryRepository {
  final DatabaseHelper _dbHelper;

  SalaryRepositoryImpl(this._dbHelper);

  @override
  Future<SalaryEntity?> getSalaryRecord(String monthYear) async {
    final db = await _dbHelper.database;
    final result = await db.query(
      DatabaseConstants.tableSalaryRecords,
      where: '${SalaryRecordsFields.monthYear} = ?',
      whereArgs: [monthYear],
    );
    if (result.isEmpty) return null;
    return SalaryModel.fromMap(result.first).toEntity();
  }

  @override
  Future<SalaryEntity> calculateMonthlySalary(int month, int year) async {
    final db = await _dbHelper.database;
    final config = await getSalaryConfig();
    if (config == null) {
      throw Exception('Salary config not found. Please complete setup first.');
    }
    final monthYear = '${year.toString()}-${month.toString().padLeft(2, '0')}';

    final monthStr = month.toString().padLeft(2, '0');
    final yearStr = year.toString();

    final attendanceResult = await db.query(
      DatabaseConstants.tableAttendance,
      where: '${AttendanceFields.date} LIKE ?',
      whereArgs: ['$yearStr-$monthStr%'],
    );

    final leaveResult = await db.query(
      DatabaseConstants.tableLeaves,
      where:
          '(${LeaveFields.startDate} LIKE ? OR ${LeaveFields.endDate} LIKE ?) AND ${LeaveFields.status} = ?',
      whereArgs: ['$yearStr-$monthStr%', '$yearStr-$monthStr%', 'approved'],
    );

    final workingDays = AppDateUtils.getWorkingDaysInMonth(month, year);
    final actualWorkingDays = attendanceResult.length;
    int paidLeavesTaken = 0;
    int unpaidLeavesTaken = 0;
    int halfDaysTaken = 0;
    int lateDays = 0;

    for (final leave in leaveResult) {
      final type = leave[LeaveFields.leaveType] as String;
      final halfDay = leave[LeaveFields.halfDay] as int? ?? 0;

      if (halfDay != 0) {
        halfDaysTaken++;
      } else if (type == 'unpaid') {
        unpaidLeavesTaken++;
      } else {
        paidLeavesTaken++;
      }
    }

    for (final att in attendanceResult) {
      final entryTime = att[AttendanceFields.entryTime] as String?;
      if (entryTime != null) {
        final hour = int.parse(entryTime.split(':')[0]);
        if (hour > 9) {
          lateDays++;
        }
      }
    }

    final salary = SalaryCalculator.calculate(
      monthlySalary: config.monthlySalary,
      totalWorkingDays: workingDays,
      actualWorkingDays: actualWorkingDays,
      paidLeavesTaken: paidLeavesTaken,
      unpaidLeavesTaken: unpaidLeavesTaken,
      halfDaysTaken: halfDaysTaken,
      lateDays: lateDays,
      config: config,
    );

    final now = AppDateUtils.getCurrentDateTimeString();
    final model = SalaryModel(
      monthYear: monthYear,
      baseSalary: salary.baseSalary,
      totalWorkingDays: salary.totalWorkingDays,
      actualWorkingDays: salary.actualWorkingDays,
      paidLeavesTaken: salary.paidLeavesTaken,
      unpaidLeavesTaken: salary.unpaidLeavesTaken,
      halfDaysTaken: salary.halfDaysTaken,
      lateDays: salary.lateDays,
      totalDeductions: salary.totalDeductions,
      netSalary: salary.netSalary,
      calculatedAt: now,
    );

    await db.insert(
      DatabaseConstants.tableSalaryRecords,
      model.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );

    return salary;
  }

  @override
  Future<List<SalaryEntity>> getSalaryHistory() async {
    final db = await _dbHelper.database;
    final result = await db.query(
      DatabaseConstants.tableSalaryRecords,
      orderBy: '${SalaryRecordsFields.monthYear} DESC',
    );
    return result.map((e) => SalaryModel.fromMap(e).toEntity()).toList();
  }

  @override
  Future<SalaryConfigEntity?> getSalaryConfig() async {
    final db = await _dbHelper.database;
    final result = await db.query(
      DatabaseConstants.tableSalaryConfig,
      where: 'id = ?',
      whereArgs: [1],
    );
    if (result.isEmpty) return null;
    return SalaryConfigModel.fromMap(result.first).toEntity();
  }

  @override
  Future<bool> isSetupComplete() async {
    final config = await getSalaryConfig();
    return config != null;
  }

  @override
  Future<void> updateSalaryConfig(SalaryConfigEntity config) async {
    final db = await _dbHelper.database;
    final now = AppDateUtils.getCurrentDateTimeString();
    final model = SalaryConfigModel.fromEntity(
      config.copyWith(updatedAt: now),
    );
    await db.insert(
      DatabaseConstants.tableSalaryConfig,
      model.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
}
