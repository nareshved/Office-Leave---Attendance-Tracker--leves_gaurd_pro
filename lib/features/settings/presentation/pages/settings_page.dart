import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/theme/color_scheme.dart';
import '../../../salary/domain/entities/salary_config_entity.dart';
import '../../../salary/presentation/bloc/salary_bloc.dart';
import '../../../salary/presentation/bloc/salary_event.dart';
import '../../../salary/presentation/bloc/salary_state.dart';
import '../widgets/theme_toggle.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SalaryBloc>()..add(LoadSalaryConfig()),
      child: const SettingsView(),
    );
  }
}

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: BlocBuilder<SalaryBloc, SalaryState>(
        builder: (context, state) {
          SalaryConfigEntity? config;
          if (state is SalaryConfigLoaded) {
            config = state.config;
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Appearance',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              const Card(child: ThemeToggle()),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Salary Configuration',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  if (config != null)
                    TextButton.icon(
                      icon: const Icon(Icons.edit, size: 18),
                      label: const Text('Edit'),
                      onPressed: () =>
                          _showEditConfigDialog(context, config!),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _buildConfigField(
                        context,
                        'Monthly Salary (₹)',
                        '₹${config?.monthlySalary.toStringAsFixed(0) ?? '50,000'}',
                        Icons.currency_rupee,
                      ),
                      const Divider(),
                      _buildConfigField(
                        context,
                        'Working Days/Month',
                        '${config?.workingDaysPerMonth ?? 22} days',
                        Icons.calendar_today,
                      ),
                      const Divider(),
                      _buildConfigField(
                        context,
                        'Working Hours/Day',
                        '${config?.workingHoursPerDay ?? 8} hrs',
                        Icons.access_time,
                      ),
                      const Divider(),
                      _buildConfigField(
                        context,
                        'Paid Leaves',
                        '${config?.paidLeavesAllowed ?? 12}',
                        Icons.event_note,
                      ),
                      const Divider(),
                      _buildConfigField(
                        context,
                        'Sick Leaves',
                        '${config?.sickLeavesAllowed ?? 6}',
                        Icons.health_and_safety,
                      ),
                      const Divider(),
                      _buildConfigField(
                        context,
                        'Casual Leaves',
                        '${config?.casualLeavesAllowed ?? 6}',
                        Icons.beach_access,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Reminders',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Card(
                child: Column(
                  children: [
                    SwitchListTile(
                      title: const Text('Entry Reminder'),
                      subtitle: const Text('9:00 AM'),
                      value: true,
                      onChanged: (v) {},
                      secondary: const Icon(Icons.login),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      title: const Text('Exit Reminder'),
                      subtitle: const Text('6:00 PM'),
                      value: true,
                      onChanged: (v) {},
                      secondary: const Icon(Icons.logout),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      title: const Text('Leave Balance Alert'),
                      subtitle: const Text('When leaves are low'),
                      value: true,
                      onChanged: (v) {},
                      secondary: const Icon(Icons.notifications_active),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'About',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _buildAboutRow('Version', '1.0.0'),
                      const Divider(),
                      _buildAboutRow('Developer', 'LeaveGuard Team'),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showEditConfigDialog(BuildContext context, SalaryConfigEntity config) {
    final salaryCtrl = TextEditingController(
        text: config.monthlySalary.toStringAsFixed(0));
    final workingDaysCtrl =
        TextEditingController(text: config.workingDaysPerMonth.toString());
    final workingHoursCtrl =
        TextEditingController(text: config.workingHoursPerDay.toString());
    final paidLeavesCtrl =
        TextEditingController(text: config.paidLeavesAllowed.toString());
    final sickLeavesCtrl =
        TextEditingController(text: config.sickLeavesAllowed.toString());
    final casualLeavesCtrl =
        TextEditingController(text: config.casualLeavesAllowed.toString());

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Edit Salary Config'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: salaryCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Monthly Salary (₹)',
                    prefixText: '₹ ',
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: workingDaysCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Working Days/Month',
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: workingHoursCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Working Hours/Day',
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: paidLeavesCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Paid Leaves Allowed',
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: sickLeavesCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Sick Leaves Allowed',
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: casualLeavesCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Casual Leaves Allowed',
                  ),
                  keyboardType: TextInputType.number,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final updated = SalaryConfigEntity(
                  id: config.id,
                  monthlySalary: double.tryParse(salaryCtrl.text) ??
                      config.monthlySalary,
                  workingDaysPerMonth: int.tryParse(workingDaysCtrl.text) ??
                      config.workingDaysPerMonth,
                  workingHoursPerDay: double.tryParse(workingHoursCtrl.text) ??
                      config.workingHoursPerDay,
                  paidLeavesAllowed: int.tryParse(paidLeavesCtrl.text) ??
                      config.paidLeavesAllowed,
                  sickLeavesAllowed: int.tryParse(sickLeavesCtrl.text) ??
                      config.sickLeavesAllowed,
                  casualLeavesAllowed: int.tryParse(casualLeavesCtrl.text) ??
                      config.casualLeavesAllowed,
                  updatedAt: DateTime.now().toIso8601String(),
                );
                context
                    .read<SalaryBloc>()
                    .add(UpdateSalaryConfigEvent(updated));
                context.read<SalaryBloc>().add(LoadSalaryConfig());
                Navigator.pop(dialogContext);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildConfigField(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) {
    return ListTile(
      leading: Icon(icon, color: AppColorScheme.primaryDark),
      title: Text(label),
      trailing: Text(
        value,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildAboutRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label),
        Text(value,
            style: const TextStyle(
                color: AppColorScheme.onSurfaceVariantDark)),
      ],
    );
  }
}
