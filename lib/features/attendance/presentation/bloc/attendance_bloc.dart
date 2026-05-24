import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:leave_guard_pro/features/attendance/domain/usecases/mark_entry.dart' as entry_usecase;
import 'package:leave_guard_pro/features/attendance/domain/usecases/mark_exit.dart' as exit_usecase;
import '../../domain/usecases/get_today_attendance.dart';
import '../../domain/usecases/get_monthly_attendance.dart';
import 'attendance_event.dart';
import 'attendance_state.dart';

class AttendanceBloc extends Bloc<AttendanceEvent, AttendanceState> {
  final entry_usecase.MarkEntry _markEntryUseCase;
  final exit_usecase.MarkExit _markExitUseCase;
  final GetTodayAttendance _getTodayAttendanceUseCase;
  final GetMonthlyAttendance _getMonthlyAttendanceUseCase;

  AttendanceBloc({
    required entry_usecase.MarkEntry markEntryUseCase,
    required exit_usecase.MarkExit markExitUseCase,
    required GetTodayAttendance getTodayAttendanceUseCase,
    required GetMonthlyAttendance getMonthlyAttendanceUseCase,
  })  : _markEntryUseCase = markEntryUseCase,
        _markExitUseCase = markExitUseCase,
        _getTodayAttendanceUseCase = getTodayAttendanceUseCase,
        _getMonthlyAttendanceUseCase = getMonthlyAttendanceUseCase,
        super(AttendanceInitial()) {
    on<LoadTodayAttendance>(_onLoadTodayAttendance);
    on<MarkEntry>(_onMarkEntry);
    on<MarkExit>(_onMarkExit);
    on<LoadMonthlyAttendance>(_onLoadMonthlyAttendance);
  }

  Future<void> _onLoadTodayAttendance(
    LoadTodayAttendance event,
    Emitter<AttendanceState> emit,
  ) async {
    emit(AttendanceLoading());
    try {
      final attendance = await _getTodayAttendanceUseCase.call();
      emit(TodayAttendanceLoaded(attendance));
    } catch (e) {
      emit(AttendanceError('Could not load today\'s attendance. $e'));
    }
  }

  Future<void> _onMarkEntry(
    MarkEntry event,
    Emitter<AttendanceState> emit,
  ) async {
    try {
      await _markEntryUseCase.call(event.timestamp);
      emit(AttendanceActionSuccess('Entry marked at ${event.timestamp.hour.toString().padLeft(2, '0')}:${event.timestamp.minute.toString().padLeft(2, '0')}'));
      add(LoadTodayAttendance());
    } catch (e) {
      emit(AttendanceError('Failed to mark entry. You may have already marked today\'s entry.'));
    }
  }

  Future<void> _onMarkExit(
    MarkExit event,
    Emitter<AttendanceState> emit,
  ) async {
    try {
      await _markExitUseCase.call(event.timestamp);
      emit(AttendanceActionSuccess('Exit marked at ${event.timestamp.hour.toString().padLeft(2, '0')}:${event.timestamp.minute.toString().padLeft(2, '0')}'));
      add(LoadTodayAttendance());
    } catch (e) {
      emit(AttendanceError('Failed to mark exit. Did you mark entry first?'));
    }
  }

  Future<void> _onLoadMonthlyAttendance(
    LoadMonthlyAttendance event,
    Emitter<AttendanceState> emit,
  ) async {
    emit(AttendanceLoading());
    try {
      final attendances = await _getMonthlyAttendanceUseCase.call(
        event.month,
        event.year,
      );
      final present = attendances.where((a) => a.status == 'present').length;
      final absent = attendances.where((a) => a.status == 'absent').length;
      final halfDay = attendances.where((a) => a.status == 'half_day').length;
      final wfh = attendances.where((a) => a.status == 'wfh').length;

      final stats = {
        'present': present,
        'absent': absent,
        'half_day': halfDay,
        'wfh': wfh,
        'total': attendances.length,
      };

      emit(MonthlyAttendanceLoaded(attendances, stats, event.month, event.year));
    } catch (e) {
      emit(AttendanceError('Could not load attendance for ${event.month}/${event.year}. $e'));
    }
  }
}
