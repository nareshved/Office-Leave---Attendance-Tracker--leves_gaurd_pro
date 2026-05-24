import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../attendance/domain/usecases/get_monthly_attendance.dart';
import '../../../attendance/domain/usecases/get_today_attendance.dart';
import '../../../leaves/domain/usecases/get_leave_balance.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final GetTodayAttendance _getTodayAttendance;
  final GetLeaveBalance _getLeaveBalance;
  final GetMonthlyAttendance _getMonthlyAttendance;

  DashboardBloc({
    required GetTodayAttendance getTodayAttendance,
    required GetLeaveBalance getLeaveBalance,
    required GetMonthlyAttendance getMonthlyAttendance,
  })  : _getTodayAttendance = getTodayAttendance,
        _getLeaveBalance = getLeaveBalance,
        _getMonthlyAttendance = getMonthlyAttendance,
        super(DashboardInitial()) {
    on<LoadDashboard>(_onLoadDashboard);
    on<RefreshDashboard>(_onRefreshDashboard);
  }

  Future<void> _onLoadDashboard(
    LoadDashboard event,
    Emitter<DashboardState> emit,
  ) async {
    emit(DashboardLoading());
    try {
      final now = DateTime.now();
      final todayAttendance = await _getTodayAttendance.call();
      final leaveBalance = await _getLeaveBalance.call();
      final attendances = await _getMonthlyAttendance.call(
        now.month,
        now.year,
      );

      final present = attendances.where((a) => a.status == 'present').length;
      final absent = attendances.where((a) => a.status == 'absent').length;
      final halfDay = attendances.where((a) => a.status == 'half_day').length;
      final wfh = attendances.where((a) => a.status == 'wfh').length;

      emit(DashboardLoaded(
        todayAttendance: todayAttendance,
        leaveBalance: leaveBalance,
        attendanceStats: {
          'present': present,
          'absent': absent,
          'half_day': halfDay,
          'wfh': wfh,
          'total': attendances.length,
        },
        currentMonth: now.month,
        currentYear: now.year,
      ));
    } catch (e) {
      emit(DashboardError('Failed to load dashboard'));
    }
  }

  Future<void> _onRefreshDashboard(
    RefreshDashboard event,
    Emitter<DashboardState> emit,
  ) async {
    add(LoadDashboard());
  }
}
