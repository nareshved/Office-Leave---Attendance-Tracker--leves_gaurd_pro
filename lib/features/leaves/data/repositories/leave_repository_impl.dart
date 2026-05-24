import 'package:sqflite/sqflite.dart';
import '../../../../core/constants/database_constants.dart';
import '../../../../core/database/database_helper.dart';
import '../../../../core/utils/date_utils.dart';
import '../../domain/entities/leave_entity.dart';
import '../../domain/repositories/leave_repository.dart';
import '../models/leave_model.dart';

class LeaveRepositoryImpl implements LeaveRepository {
  final DatabaseHelper _dbHelper;

  LeaveRepositoryImpl(this._dbHelper);

  @override
  Future<void> applyLeave(LeaveEntity leave) async {
    final db = await _dbHelper.database;
    final now = AppDateUtils.getCurrentDateTimeString();
    final model = LeaveModel.fromEntity(
      leave.copyWith(
        status: 'pending',
        createdAt: now,
        updatedAt: now,
      ),
    );

    await db.insert(
      DatabaseConstants.tableLeaves,
      model.toMap(),
      conflictAlgorithm: ConflictAlgorithm.rollback,
    );
  }

  @override
  Future<List<LeaveEntity>> getLeaves({int? month, int? year}) async {
    final db = await _dbHelper.database;
    final now = DateTime.now();

    List<Map<String, dynamic>> result;

    if (month != null && year != null) {
      final monthStr = month.toString().padLeft(2, '0');
      final prefix = '$year-$monthStr';
      result = await db.query(
        DatabaseConstants.tableLeaves,
        where: '${LeaveFields.startDate} LIKE ?',
        whereArgs: ['$prefix%'],
        orderBy: '${LeaveFields.startDate} DESC',
      );
    } else {
      final yearStr = now.year.toString();
      result = await db.query(
        DatabaseConstants.tableLeaves,
        where: '${LeaveFields.startDate} LIKE ?',
        whereArgs: ['$yearStr%'],
        orderBy: '${LeaveFields.startDate} DESC',
      );
    }

    return result.map((e) => LeaveModel.fromMap(e).toEntity()).toList();
  }

  @override
  Future<Map<String, int>> getLeaveBalance() async {
    final db = await _dbHelper.database;

    final configResult = await db.query(
      DatabaseConstants.tableSalaryConfig,
      where: 'id = ?',
      whereArgs: [1],
    );

    final config = configResult.isEmpty
        ? {'paid': 12, 'sick': 6, 'casual': 6}
        : {
            'paid': configResult.first['paid_leaves_allowed'] as int? ?? 12,
            'sick': configResult.first['sick_leaves_allowed'] as int? ?? 6,
            'casual': configResult.first['casual_leaves_allowed'] as int? ?? 6,
          };

    final now = DateTime.now();
    final yearStr = now.year.toString();

    final leavesResult = await db.query(
      DatabaseConstants.tableLeaves,
      where: '${LeaveFields.startDate} LIKE ? AND ${LeaveFields.status} = ?',
      whereArgs: ['$yearStr%', 'approved'],
    );

    int usedPaid = 0, usedSick = 0, usedCasual = 0, usedUnpaid = 0;

    for (final leave in leavesResult) {
      final type = leave[LeaveFields.leaveType] as String;
      final halfDay = leave[LeaveFields.halfDay] as int? ?? 0;
      final start = AppDateUtils.parseDate(
          leave[LeaveFields.startDate] as String);
      final end = AppDateUtils.parseDate(
          leave[LeaveFields.endDate] as String);
      final days = halfDay != 0 ? 1 : end.difference(start).inDays + 1;

      switch (type) {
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

    return {
      'paidRemaining': (config['paid'] ?? 12) - usedPaid,
      'sickRemaining': (config['sick'] ?? 6) - usedSick,
      'casualRemaining': (config['casual'] ?? 6) - usedCasual,
      'totalUsed': usedPaid + usedSick + usedCasual + usedUnpaid,
      'unpaidTaken': usedUnpaid,
    };
  }

  @override
  Future<void> cancelLeave(int leaveId) async {
    final db = await _dbHelper.database;
    final now = AppDateUtils.getCurrentDateTimeString();

    await db.update(
      DatabaseConstants.tableLeaves,
      {
        LeaveFields.status: 'cancelled',
        LeaveFields.updatedAt: now,
      },
      where: '${LeaveFields.id} = ?',
      whereArgs: [leaveId],
    );
  }

  @override
  Future<void> updateLeave(LeaveEntity leave) async {
    final db = await _dbHelper.database;
    final now = AppDateUtils.getCurrentDateTimeString();
    final model = LeaveModel.fromEntity(leave.copyWith(updatedAt: now));

    await db.update(
      DatabaseConstants.tableLeaves,
      model.toMap(),
      where: '${LeaveFields.id} = ?',
      whereArgs: [leave.id],
    );
  }
}
