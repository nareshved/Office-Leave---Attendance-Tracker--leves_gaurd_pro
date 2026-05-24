import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/theme/color_scheme.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/utils/csv_exporter.dart';
import '../bloc/attendance_bloc.dart';
import '../bloc/attendance_event.dart';
import '../bloc/attendance_state.dart';
import '../widgets/attendance_card.dart';

class AttendancePage extends StatelessWidget {
  const AttendancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final now = DateTime.now();
        return getIt<AttendanceBloc>()
          ..add(LoadTodayAttendance())
          ..add(LoadMonthlyAttendance(now.month, now.year));
      },
      child: const AttendanceView(),
    );
  }
}

class AttendanceView extends StatelessWidget {
  const AttendanceView({super.key});

  static const _dayHeaders = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance'),
        actions: [
          BlocBuilder<AttendanceBloc, AttendanceState>(
            buildWhen: (prev, current) =>
                current is MonthlyAttendanceLoaded ||
                current is AttendanceLoading,
            builder: (context, state) {
              if (state is AttendanceLoading) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                );
              }
              if (state is MonthlyAttendanceLoaded) {
                return IconButton(
                  icon: const Icon(Icons.file_download),
                  tooltip: 'Export CSV',
                  onPressed: () => _exportCsv(context, state),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: BlocConsumer<AttendanceBloc, AttendanceState>(
        listener: (context, state) {
          if (state is AttendanceActionSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColorScheme.present,
              ),
            );
          }
          if (state is AttendanceError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColorScheme.absent,
              ),
            );
          }
        },
        builder: (context, state) {
          final today = state is TodayAttendanceLoaded
              ? state.attendance
              : null;
          final monthly = state is MonthlyAttendanceLoaded ? state : null;

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: AttendanceCard(attendance: today),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      monthly != null
                          ? AppDateUtils.formatMonthYear(
                              monthly.month, monthly.year)
                          : AppDateUtils.formatMonthYear(
                              DateTime.now().month, DateTime.now().year),
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.chevron_left),
                          onPressed: () {
                            final current = monthly != null
                                ? DateTime(monthly.year, monthly.month)
                                : DateTime.now();
                            final prev = DateTime(
                                current.year, current.month - 1);
                            context.read<AttendanceBloc>().add(
                                  LoadMonthlyAttendance(
                                      prev.month, prev.year),
                                );
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.chevron_right),
                          onPressed: () {
                            final current = monthly != null
                                ? DateTime(monthly.year, monthly.month)
                                : DateTime.now();
                            final next = DateTime(
                                current.year, current.month + 1);
                            context.read<AttendanceBloc>().add(
                                  LoadMonthlyAttendance(
                                      next.month, next.year),
                                );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: _dayHeaders
                      .map(
                        (day) => Expanded(
                          child: Center(
                            child: Text(
                              day,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColorScheme.onSurfaceVariantDark,
                              ),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
              const SizedBox(height: 4),
              if (monthly != null)
                Expanded(
                  child: _buildCalendarView(context, monthly),
                )
              else
                const Expanded(
                  child: Center(child: CircularProgressIndicator()),
                ),
            ],
          );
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
              } else {
                context.read<AttendanceBloc>().add(MarkEntry(now));
              }
            },
            icon: Icon(isCheckedIn ? Icons.logout : Icons.login),
            label: Text(isCheckedIn ? 'Mark Exit' : 'Mark Entry'),
          );
        },
      ),
    );
  }

  Future<void> _exportCsv(
      BuildContext context, MonthlyAttendanceLoaded state) async {
    try {
      await CsvExporter.shareAttendance(
        records: state.attendances,
        month: state.month,
        year: state.year,
      );
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Export failed: $e'),
            backgroundColor: AppColorScheme.absent,
          ),
        );
      }
    }
  }

  Widget _buildCalendarView(
    BuildContext context,
    MonthlyAttendanceLoaded state,
  ) {
    final daysInMonth = DateTime(
      state.year,
      state.month + 1,
      0,
    ).day;
    final firstWeekday = DateTime(
      state.year,
      state.month,
      1,
    ).weekday;

    final attendanceMap = <String, String>{};
    for (final a in state.attendances) {
      attendanceMap[a.date] = a.status;
    }

    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        childAspectRatio: 1.1,
        crossAxisSpacing: 4,
        mainAxisSpacing: 4,
      ),
      itemCount: daysInMonth + firstWeekday - 1,
      itemBuilder: (context, index) {
        if (index < firstWeekday - 1) {
          return const SizedBox.shrink();
        }

        final day = index - firstWeekday + 2;
        final dateStr =
            '${state.year}-${state.month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}';
        final status = attendanceMap[dateStr];
        final isToday = dateStr == AppDateUtils.getTodayDateString();

        Color? bgColor;
        if (status == 'present') bgColor = AppColorScheme.present;
        if (status == 'absent') bgColor = AppColorScheme.absent;
        if (status == 'half_day') bgColor = AppColorScheme.halfDay;
        if (status == 'wfh') bgColor = AppColorScheme.wfh;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          decoration: BoxDecoration(
            color: bgColor?.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(8),
            border: isToday
                ? Border.all(color: AppColorScheme.primaryDark, width: 2)
                : null,
          ),
          child: Center(
            child: Text(
              '$day',
              style: TextStyle(
                fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                color: bgColor ?? AppColorScheme.onSurfaceDark,
                fontSize: 13,
              ),
            ),
          ),
        );
      },
    );
  }
}
