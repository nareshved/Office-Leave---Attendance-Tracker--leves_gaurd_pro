import '../../../attendance/domain/entities/attendance_entity.dart';

abstract class AttendanceEvent {}

class LoadTodayAttendance extends AttendanceEvent {}

class MarkEntry extends AttendanceEvent {
  final DateTime timestamp;
  MarkEntry(this.timestamp);
}

class MarkExit extends AttendanceEvent {
  final DateTime timestamp;
  MarkExit(this.timestamp);
}

class LoadMonthlyAttendance extends AttendanceEvent {
  final int month;
  final int year;
  LoadMonthlyAttendance(this.month, this.year);
}

class UpdateAttendance extends AttendanceEvent {
  final AttendanceEntity attendance;
  UpdateAttendance(this.attendance);
}
