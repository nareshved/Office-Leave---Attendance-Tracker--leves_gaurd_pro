import '../../domain/entities/attendance_entity.dart';

abstract class AttendanceState {}

class AttendanceInitial extends AttendanceState {}

class AttendanceLoading extends AttendanceState {}

class TodayAttendanceLoaded extends AttendanceState {
  final AttendanceEntity? attendance;
  TodayAttendanceLoaded(this.attendance);
}

class MonthlyAttendanceLoaded extends AttendanceState {
  final List<AttendanceEntity> attendances;
  final Map<String, int> stats;
  final int month;
  final int year;
  MonthlyAttendanceLoaded(this.attendances, this.stats, this.month, this.year);
}

class AttendanceError extends AttendanceState {
  final String message;
  AttendanceError(this.message);
}

class AttendanceActionSuccess extends AttendanceState {
  final String message;
  AttendanceActionSuccess(this.message);
}
