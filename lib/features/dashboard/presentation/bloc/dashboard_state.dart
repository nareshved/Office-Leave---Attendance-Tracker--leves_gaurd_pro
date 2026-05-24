import '../../../attendance/domain/entities/attendance_entity.dart';

abstract class DashboardState {}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoaded extends DashboardState {
  final AttendanceEntity? todayAttendance;
  final Map<String, int> leaveBalance;
  final Map<String, int> attendanceStats;
  final int currentMonth;
  final int currentYear;

  DashboardLoaded({
    this.todayAttendance,
    required this.leaveBalance,
    required this.attendanceStats,
    required this.currentMonth,
    required this.currentYear,
  });
}

class DashboardError extends DashboardState {
  final String message;
  DashboardError(this.message);
}
