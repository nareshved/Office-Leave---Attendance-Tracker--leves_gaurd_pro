import '../entities/attendance_entity.dart';

abstract class AttendanceRepository {
  Future<AttendanceEntity?> getTodayAttendance();
  Future<void> markEntry(DateTime time);
  Future<void> markExit(DateTime time);
  Future<List<AttendanceEntity>> getMonthlyAttendance(int month, int year);
  Future<void> updateAttendance(AttendanceEntity attendance);
  Future<Map<String, int>> getAttendanceStats(int month, int year);
}
