import 'package:get_it/get_it.dart';
import '../database/database_helper.dart';
import '../notifications/notification_helper.dart';
import '../../features/attendance/data/repositories/attendance_repository_impl.dart';
import '../../features/attendance/domain/repositories/attendance_repository.dart';
import '../../features/attendance/domain/usecases/get_today_attendance.dart';
import '../../features/attendance/domain/usecases/get_monthly_attendance.dart';
import '../../features/attendance/domain/usecases/mark_entry.dart';
import '../../features/attendance/domain/usecases/mark_exit.dart';
import '../../features/attendance/presentation/bloc/attendance_bloc.dart';
import '../../features/leaves/data/repositories/leave_repository_impl.dart';
import '../../features/leaves/domain/repositories/leave_repository.dart';
import '../../features/leaves/domain/usecases/apply_leave.dart';
import '../../features/leaves/domain/usecases/get_leaves.dart';
import '../../features/leaves/domain/usecases/get_leave_balance.dart';
import '../../features/leaves/domain/usecases/cancel_leave.dart';
import '../../features/leaves/presentation/bloc/leave_bloc.dart';
import '../../features/salary/data/repositories/salary_repository_impl.dart';
import '../../features/salary/domain/repositories/salary_repository.dart';
import '../../features/salary/domain/usecases/calculate_monthly_salary.dart';
import '../../features/salary/domain/usecases/get_salary_history.dart';
import '../../features/salary/domain/usecases/update_salary_config.dart';
import '../../features/salary/presentation/bloc/salary_bloc.dart';
import '../../features/dashboard/presentation/bloc/dashboard_bloc.dart';

final getIt = GetIt.instance;

Future<void> initDependencies() async {
  await _initCore();
  _initAttendance();
  _initLeaves();
  _initSalary();
  _initDashboard();
}

Future<void> _initCore() async {
  getIt.registerLazySingleton<DatabaseHelper>(() => DatabaseHelper());
  await getIt<DatabaseHelper>().database;
  await NotificationHelper.initialize();
}

void _initAttendance() {
  getIt.registerLazySingleton<AttendanceRepository>(
    () => AttendanceRepositoryImpl(getIt<DatabaseHelper>()),
  );

  getIt.registerLazySingleton(() => GetTodayAttendance(getIt<AttendanceRepository>()));
  getIt.registerLazySingleton(() => MarkEntry(getIt<AttendanceRepository>()));
  getIt.registerLazySingleton(() => MarkExit(getIt<AttendanceRepository>()));
  getIt.registerLazySingleton(() => GetMonthlyAttendance(getIt<AttendanceRepository>()));

  getIt.registerFactory(
    () => AttendanceBloc(
      markEntryUseCase: getIt(),
      markExitUseCase: getIt(),
      getTodayAttendanceUseCase: getIt(),
      getMonthlyAttendanceUseCase: getIt(),
    ),
  );
}

void _initLeaves() {
  getIt.registerLazySingleton<LeaveRepository>(
    () => LeaveRepositoryImpl(getIt<DatabaseHelper>()),
  );

  getIt.registerLazySingleton(() => ApplyLeave(getIt<LeaveRepository>()));
  getIt.registerLazySingleton(() => GetLeaves(getIt<LeaveRepository>()));
  getIt.registerLazySingleton(() => GetLeaveBalance(getIt<LeaveRepository>()));
  getIt.registerLazySingleton(() => CancelLeave(getIt<LeaveRepository>()));

  getIt.registerFactory(
    () => LeaveBloc(
      applyLeave: getIt(),
      getLeaves: getIt(),
      getLeaveBalance: getIt(),
      cancelLeave: getIt(),
    ),
  );
}

void _initSalary() {
  getIt.registerLazySingleton<SalaryRepository>(
    () => SalaryRepositoryImpl(getIt<DatabaseHelper>()),
  );

  getIt.registerLazySingleton(() => CalculateMonthlySalary(getIt<SalaryRepository>()));
  getIt.registerLazySingleton(() => GetSalaryHistory(getIt<SalaryRepository>()));
  getIt.registerLazySingleton(() => UpdateSalaryConfig(getIt<SalaryRepository>()));

  getIt.registerFactory(
    () => SalaryBloc(
      calculateMonthlySalary: getIt(),
      getSalaryHistory: getIt(),
      updateSalaryConfig: getIt(),
    ),
  );
}

void _initDashboard() {
  getIt.registerFactory(() => DashboardBloc(
    getTodayAttendance: getIt(),
    getLeaveBalance: getIt(),
    getMonthlyAttendance: getIt(),
  ));
}
