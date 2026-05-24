import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/theme/color_scheme.dart';
import '../../../../core/utils/payslip_generator.dart';
import '../../domain/entities/salary_entity.dart';
import '../bloc/salary_bloc.dart';
import '../bloc/salary_event.dart';
import '../bloc/salary_state.dart';
import '../widgets/salary_card.dart';
import '../widgets/deduction_breakdown.dart';

class SalaryPage extends StatelessWidget {
  const SalaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    return BlocProvider(
      create: (context) =>
          getIt<SalaryBloc>()..add(CalculateSalary(now.month, now.year)),
      child: const SalaryView(),
    );
  }
}

class SalaryView extends StatelessWidget {
  const SalaryView({super.key});

  static const _months = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Salary'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            tooltip: 'Salary History',
            onPressed: () =>
                context.read<SalaryBloc>().add(LoadSalaryHistory()),
          ),
        ],
      ),
      body: BlocConsumer<SalaryBloc, SalaryState>(
        listener: (context, state) {
          if (state is SalaryActionSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColorScheme.present,
              ),
            );
          }
          if (state is SalaryError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColorScheme.absent,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is SalaryLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is SalaryError) {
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
                    onPressed: () {
                      final now = DateTime.now();
                      context
                          .read<SalaryBloc>()
                          .add(CalculateSalary(now.month, now.year));
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (state is SalaryHistoryLoaded) {
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.history.length,
              itemBuilder: (context, index) {
                final s = state.history[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: SalaryCard(salary: s),
                );
              },
            );
          }

          if (state is SalaryLoaded) {
            return _buildSalaryContent(context, state);
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildSalaryContent(BuildContext context, SalaryLoaded state) {
    final s = state.salary;
    final monthYear =
        '${state.year.toString()}-${state.month.toString().padLeft(2, '0')}';

    return RefreshIndicator(
      onRefresh: () async {
        context
            .read<SalaryBloc>()
            .add(CalculateSalary(state.month, state.year));
      },
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${_months[state.month - 1]} ${state.year}',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.chevron_left),
                    onPressed: () {
                      final prevMonth = state.month == 1
                          ? 12
                          : state.month - 1;
                      final prevYear = state.month == 1
                          ? state.year - 1
                          : state.year;
                      context.read<SalaryBloc>().add(
                            CalculateSalary(prevMonth, prevYear),
                          );
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.chevron_right),
                    onPressed: () {
                      final nextMonth = state.month == 12
                          ? 1
                          : state.month + 1;
                      final nextYear = state.month == 12
                          ? state.year + 1
                          : state.year;
                      context.read<SalaryBloc>().add(
                            CalculateSalary(nextMonth, nextYear),
                          );
                    },
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          SalaryCard(salary: s),
          const SizedBox(height: 16),
          DeductionBreakdown(
            unpaidLeavesTaken: s.unpaidLeavesTaken,
            halfDaysTaken: s.halfDaysTaken,
            lateDays: s.lateDays,
            totalDeductions: s.totalDeductions,
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Salary Details',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  _buildDetailRow(
                    'Working Days',
                    '${s.actualWorkingDays}/${s.totalWorkingDays}',
                  ),
                  _buildDetailRow(
                    'Paid Leaves Taken',
                    '${s.paidLeavesTaken}',
                  ),
                  _buildDetailRow(
                    'Deduction Rate',
                    '${s.totalDeductions > 0 ? ((s.totalDeductions / s.baseSalary) * 100).toStringAsFixed(1) : "0"}%',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () => _exportPayslip(context, s, monthYear),
            icon: const Icon(Icons.picture_as_pdf),
            label: const Text('Export Payslip as PDF'),
            style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(16)),
          ),
        ],
      ),
    );
  }

  Future<void> _exportPayslip(
      BuildContext context, SalaryEntity salary, String monthYear) async {
    try {
      await PayslipGenerator.sharePayslip(
        salary: salary,
        monthYear: monthYear,
        employeeName: 'Employee',
        companyName: 'LeaveGuard Pro',
      );
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Payslip exported successfully')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to export: $e')),
        );
      }
    }
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(
                  color: AppColorScheme.onSurfaceVariantDark)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
