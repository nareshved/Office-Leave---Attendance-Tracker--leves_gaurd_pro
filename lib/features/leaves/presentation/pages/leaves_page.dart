import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/theme/color_scheme.dart';
import '../../domain/entities/leave_entity.dart';
import '../bloc/leave_bloc.dart';
import '../bloc/leave_event.dart';
import '../bloc/leave_state.dart';
import '../widgets/leave_balance_widget.dart';
import '../widgets/leave_card.dart';

class LeavesPage extends StatelessWidget {
  const LeavesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<LeaveBloc>()
        ..add(LoadLeaveBalance())
        ..add(LoadLeaves()),
      child: const LeavesView(),
    );
  }
}

class LeavesView extends StatelessWidget {
  const LeavesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Leaves'),
      ),
      body: BlocConsumer<LeaveBloc, LeaveState>(
        listener: (context, state) {
          if (state is LeaveActionSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColorScheme.present,
              ),
            );
            context.read<LeaveBloc>().add(LoadLeaveBalance());
          }
          if (state is LeaveError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColorScheme.absent,
              ),
            );
          }
        },
        builder: (context, state) {
          return RefreshIndicator(
            onRefresh: () async {
              context.read<LeaveBloc>().add(LoadLeaves());
              context.read<LeaveBloc>().add(LoadLeaveBalance());
            },
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (state is LeaveBalanceLoaded)
                  LeaveBalanceWidget(balance: state.balance),
                const SizedBox(height: 16),
                Text(
                  'Leave History',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                if (state is LeaveLoading)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32),
                      child: CircularProgressIndicator(),
                    ),
                  )
                else if (state is LeavesLoaded && state.leaves.isEmpty)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        children: [
                          Icon(
                            Icons.event_busy,
                            size: 48,
                            color: AppColorScheme.onSurfaceVariantDark
                                .withValues(alpha: 0.5),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No leaves applied yet',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  )
                else if (state is LeavesLoaded)
                  ...state.leaves.map(
                    (leave) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: LeaveCard(
                        leave: leave,
                        onCancel: leave.status == 'pending' && leave.id != null
                            ? () => context
                                .read<LeaveBloc>()
                                .add(CancelLeaveEvent(leave.id!))
                            : null,
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showApplyLeaveDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showApplyLeaveDialog(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    DateTimeRange? dateRange;
    String leaveType = 'casual';
    String reason = '';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColorScheme.surfaceContainerDark,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                left: 24,
                right: 24,
                top: 24,
              ),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Apply Leave',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    InkWell(
                      onTap: () async {
                        final picked = await showDateRangePicker(
                          context: context,
                          firstDate: DateTime.now(),
                          lastDate:
                              DateTime.now().add(const Duration(days: 365)),
                          initialDateRange: dateRange,
                        );
                        if (picked != null) {
                          setDialogState(() => dateRange = picked);
                        }
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: InputDecorator(
                        decoration: InputDecoration(
                          labelText: 'Date Range',
                          prefixIcon: const Icon(Icons.date_range),
                          errorText: dateRange == null
                              ? null
                              : null,
                        ),
                        child: Text(
                          dateRange != null
                              ? '${dateRange!.start.day}/${dateRange!.start.month}/${dateRange!.start.year} → ${dateRange!.end.day}/${dateRange!.end.month}/${dateRange!.end.year}'
                              : 'Tap to select dates',
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    InputDecorator(
                      decoration: const InputDecoration(
                        labelText: 'Leave Type',
                        prefixIcon: Icon(Icons.category),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: leaveType,
                          isDense: true,
                          isExpanded: true,
                          items: const [
                            DropdownMenuItem(
                                value: 'casual',
                                child: Text('Casual Leave')),
                            DropdownMenuItem(
                                value: 'sick', child: Text('Sick Leave')),
                            DropdownMenuItem(
                                value: 'paid', child: Text('Paid Leave')),
                            DropdownMenuItem(
                                value: 'unpaid',
                                child: Text('Unpaid Leave')),
                          ],
                          onChanged: (v) {
                            if (v != null) {
                              setDialogState(() => leaveType = v);
                            }
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: 'Reason (optional)',
                        prefixIcon: Icon(Icons.description),
                      ),
                      maxLines: 3,
                      onChanged: (v) => reason = v,
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () {
                        if (dateRange == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content:
                                  Text('Please select a date range first'),
                              backgroundColor: AppColorScheme.absent,
                            ),
                          );
                          return;
                        }
                        final now = DateTime.now();
                        context.read<LeaveBloc>().add(
                              ApplyLeaveEvent(
                                LeaveEntity(
                                  startDate: dateRange!.start
                                      .toIso8601String()
                                      .split('T')[0],
                                  endDate: dateRange!.end
                                      .toIso8601String()
                                      .split('T')[0],
                                  leaveType: leaveType,
                                  reason:
                                      reason.isEmpty ? null : reason,
                                  status: 'pending',
                                  createdAt: now.toIso8601String(),
                                  updatedAt: now.toIso8601String(),
                                ),
                              ),
                            );
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Apply Leave',
                          style: TextStyle(fontSize: 16)),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
