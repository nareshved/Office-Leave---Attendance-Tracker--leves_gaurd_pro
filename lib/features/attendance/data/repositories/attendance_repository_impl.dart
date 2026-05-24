import 'package:sqflite/sqflite.dart';
import '../../../../core/constants/database_constants.dart';
import '../../../../core/database/database_helper.dart';
import '../../../../core/utils/date_utils.dart';
import '../../domain/entities/attendance_entity.dart';
import '../../domain/repositories/attendance_repository.dart';
import '../models/attendance_model.dart';

class AttendanceRepositoryImpl implements AttendanceRepository {
  final DatabaseHelper _dbHelper;

  AttendanceRepositoryImpl(this._dbHelper);

  @override
  Future<AttendanceEntity?> getTodayAttendance() async {
    final db = await _dbHelper.database;
    final today = AppDateUtils.getTodayDateString();
    final result = await db.query(
      DatabaseConstants.tableAttendance,
      where: '${AttendanceFields.date} = ?',
      whereArgs: [today],
    );
    if (result.isEmpty) return null;
    return AttendanceModel.fromMap(result.first).toEntity();
  }

  @override
  Future<void> markEntry(DateTime time) async {
    final db = await _dbHelper.database;
    final today = AppDateUtils.getTodayDateString();
    final now = AppDateUtils.getCurrentDateTimeString();
    final timeStr = AppDateUtils.formatTime(time);

    await db.insert(
      DatabaseConstants.tableAttendance,
      {
        AttendanceFields.date: today,
        AttendanceFields.entryTime: timeStr,
        AttendanceFields.status: 'present',
        AttendanceFields.createdAt: now,
        AttendanceFields.updatedAt: now,
      },
      conflictAlgorithm: ConflictAlgorithm.rollback,
    );
  }

  @override
  Future<void> markExit(DateTime time) async {
    final db = await _dbHelper.database;
    final today = AppDateUtils.getTodayDateString();
    final now = AppDateUtils.getCurrentDateTimeString();
    final timeStr = AppDateUtils.formatTime(time);

    final existing = await db.query(
      DatabaseConstants.tableAttendance,
      where: '${AttendanceFields.date} = ?',
      whereArgs: [today],
    );

    if (existing.isEmpty) return;

    final entryTimeStr = existing.first[AttendanceFields.entryTime] as String?;
    double? totalHours;

    if (entryTimeStr != null) {
      final entryParts = entryTimeStr.split(':');
      final exitParts = timeStr.split(':');
      final now = DateTime.now();
      totalHours = AppDateUtils.calculateHoursBetween(
        DateTime(now.year, now.month, now.day, int.parse(entryParts[0]), int.parse(entryParts[1])),
        DateTime(now.year, now.month, now.day, int.parse(exitParts[0]), int.parse(exitParts[1])),
      );
    }

    String status = 'present';
    if (totalHours != null) {
      if (totalHours < 4) {
        status = 'absent';
      } else if (totalHours < 6) {
        status = 'half_day';
      }
    }

    await db.update(
      DatabaseConstants.tableAttendance,
      {
        AttendanceFields.exitTime: timeStr,
        AttendanceFields.totalHours: totalHours,
        AttendanceFields.status: status,
        AttendanceFields.updatedAt: now,
      },
      where: '${AttendanceFields.date} = ?',
      whereArgs: [today],
    );
  }

  @override
  Future<List<AttendanceEntity>> getMonthlyAttendance(
      int month, int year) async {
    final db = await _dbHelper.database;
    final monthStr = month.toString().padLeft(2, '0');
    final yearStr = year.toString();
    final prefix = '$yearStr-$monthStr';

    final result = await db.query(
      DatabaseConstants.tableAttendance,
      where: '${AttendanceFields.date} LIKE ?',
      whereArgs: ['$prefix%'],
      orderBy: '${AttendanceFields.date} ASC',
    );

    return result
        .map((e) => AttendanceModel.fromMap(e).toEntity())
        .toList();
  }

  @override
  Future<void> updateAttendance(AttendanceEntity attendance) async {
    final db = await _dbHelper.database;
    final now = AppDateUtils.getCurrentDateTimeString();
    final model = AttendanceModel.fromEntity(
      attendance.copyWith(updatedAt: now),
    );

    await db.update(
      DatabaseConstants.tableAttendance,
      model.toMap(),
      where: '${AttendanceFields.id} = ?',
      whereArgs: [attendance.id],
    );
  }

  @override
  Future<Map<String, int>> getAttendanceStats(int month, int year) async {
    final attendances = await getMonthlyAttendance(month, year);
    int present = 0;
    int absent = 0;
    int halfDay = 0;
    int wfh = 0;

    for (final a in attendances) {
      switch (a.status) {
        case 'present':
          present++;
          break;
        case 'absent':
          absent++;
          break;
        case 'half_day':
          halfDay++;
          break;
        case 'wfh':
          wfh++;
          break;
      }
    }

    return {
      'present': present,
      'absent': absent,
      'half_day': halfDay,
      'wfh': wfh,
      'total': attendances.length,
    };
  }
}
