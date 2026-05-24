import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/theme/color_scheme.dart';
import '../../../attendance/presentation/bloc/attendance_bloc.dart';
import '../../../attendance/presentation/bloc/attendance_event.dart';
import '../../../attendance/presentation/bloc/attendance_state.dart';
import '../../../attendance/presentation/widgets/attendance_card.dart';
import '../bloc/dashboard_bloc.dart';
import '../bloc/dashboard_event.dart';
import '../bloc/dashboard_state.dart';
import '../widgets/stats_overview.dart';
import '../widgets/upcoming_leaves.dart';
import '../widgets/monthly_chart.dart';
import '../widgets/attendance_pie_chart.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => getIt<DashboardBloc>()..add(LoadDashboard()),
        ),
        BlocProvider(
          create: (context) => getIt<AttendanceBloc>()
            ..add(LoadTodayAttendance()),
        ),
      ],
      child: const DashboardView(),
    );
  }
}

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LeaveGuard Pro'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.pushNamed(context, '/settings'),
          ),
        ],
      ),
      body: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          if (state is DashboardLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is DashboardError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline,
                      size: 48, color: AppColorScheme.absent),
                  const SizedBox(height: 16),
                  Text(state.message),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () =>
                        context.read<DashboardBloc>().add(LoadDashboard()),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (state is DashboardLoaded) {
            return _buildDashboardContent(context, state);
          }

          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: BlocBuilder<AttendanceBloc, AttendanceState>(
        builder: (context, state) {
          final attendance = state is TodayAttendanceLoaded
              ? state.attendance
              : null;
          final isCheckedIn =
              attendance != null && attendance.exitTime == null;

          return FloatingActionButton.extended(
            onPressed: () {
              final now = DateTime.now();
              if (isCheckedIn) {
                context.read<AttendanceBloc>().add(MarkExit(now));
                context.read<DashboardBloc>().add(LoadDashboard());
              } else {
                context.read<AttendanceBloc>().add(MarkEntry(now));
                context.read<DashboardBloc>().add(LoadDashboard());
              }
            },
            icon: Icon(isCheckedIn ? Icons.logout : Icons.login),
            label: Text(isCheckedIn ? 'Mark Exit' : 'Mark Entry'),
            backgroundColor: isCheckedIn
                ? AppColorScheme.absent.withValues(alpha: 0.8)
                : AppColorScheme.primaryDark,
          );
        },
      ),
    );
  }

  Widget _buildDashboardContent(
    BuildContext context,
    DashboardLoaded state,
  ) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<DashboardBloc>().add(RefreshDashboard());
      },
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          BlocBuilder<AttendanceBloc, AttendanceState>(
            builder: (context, attState) {
              final attendance = attState is TodayAttendanceLoaded
                  ? attState.attendance
                  : null;
              return AttendanceCard(attendance: attendance);
            },
          ),
          const SizedBox(height: 16),
          StatsOverview(
            attendanceStats: state.attendanceStats,
            leaveBalance: state.leaveBalance,
          ),
          const SizedBox(height: 16),
          MonthlyChart(stats: state.attendanceStats),
          const SizedBox(height: 16),
          AttendancePieChart(stats: state.attendanceStats),
          const SizedBox(height: 16),
          const UpcomingLeaves(),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}
