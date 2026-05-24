import 'package:flutter/material.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/theme/color_scheme.dart';
import '../../../salary/domain/entities/salary_config_entity.dart';
import '../../../salary/domain/repositories/salary_repository.dart';

class SetupPage extends StatefulWidget {
  final VoidCallback onComplete;
  const SetupPage({super.key, required this.onComplete});

  @override
  State<SetupPage> createState() => _SetupPageState();
}

class _SetupPageState extends State<SetupPage> {
  final _formKey = GlobalKey<FormState>();
  final _salaryCtrl = TextEditingController(text: '50000');
  final _workingDaysCtrl = TextEditingController(text: '22');
  final _workingHoursCtrl = TextEditingController(text: '8');
  final _paidLeavesCtrl = TextEditingController(text: '12');
  final _sickLeavesCtrl = TextEditingController(text: '6');
  final _casualLeavesCtrl = TextEditingController(text: '6');
  bool _isSaving = false;

  @override
  void dispose() {
    _salaryCtrl.dispose();
    _workingDaysCtrl.dispose();
    _workingHoursCtrl.dispose();
    _paidLeavesCtrl.dispose();
    _sickLeavesCtrl.dispose();
    _casualLeavesCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorScheme.backgroundDark,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    Icons.shield_outlined,
                    size: 80,
                    color: AppColorScheme.primaryDark,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'LeaveGuard Pro',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Set up your salary configuration to get started',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 32),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          TextFormField(
                            controller: _salaryCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Monthly Salary',
                              prefixText: '₹ ',
                              prefixIcon: Icon(Icons.currency_rupee),
                            ),
                            keyboardType: TextInputType.number,
                            validator: (v) =>
                                v == null || v.isEmpty ? 'Required' : null,
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _workingDaysCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Working Days per Month',
                              prefixIcon: Icon(Icons.calendar_today),
                            ),
                            keyboardType: TextInputType.number,
                            validator: (v) =>
                                v == null || v.isEmpty ? 'Required' : null,
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _workingHoursCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Working Hours per Day',
                              prefixIcon: Icon(Icons.access_time),
                            ),
                            keyboardType: TextInputType.number,
                            validator: (v) =>
                                v == null || v.isEmpty ? 'Required' : null,
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _paidLeavesCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Paid Leaves (Yearly)',
                              prefixIcon: Icon(Icons.event_note),
                            ),
                            keyboardType: TextInputType.number,
                            validator: (v) =>
                                v == null || v.isEmpty ? 'Required' : null,
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _sickLeavesCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Sick Leaves (Yearly)',
                              prefixIcon: Icon(Icons.health_and_safety),
                            ),
                            keyboardType: TextInputType.number,
                            validator: (v) =>
                                v == null || v.isEmpty ? 'Required' : null,
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _casualLeavesCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Casual Leaves (Yearly)',
                              prefixIcon: Icon(Icons.beach_access),
                            ),
                            keyboardType: TextInputType.number,
                            validator: (v) =>
                                v == null || v.isEmpty ? 'Required' : null,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _isSaving
                      ? const Center(child: CircularProgressIndicator())
                      : ElevatedButton(
                          onPressed: _saveSetup,
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: const Text(
                            'Get Started',
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _saveSetup() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      final config = SalaryConfigEntity(
        monthlySalary: double.parse(_salaryCtrl.text),
        workingDaysPerMonth: int.parse(_workingDaysCtrl.text),
        workingHoursPerDay: double.parse(_workingHoursCtrl.text),
        paidLeavesAllowed: int.parse(_paidLeavesCtrl.text),
        sickLeavesAllowed: int.parse(_sickLeavesCtrl.text),
        casualLeavesAllowed: int.parse(_casualLeavesCtrl.text),
        updatedAt: DateTime.now().toIso8601String(),
      );

      await getIt<SalaryRepository>().updateSalaryConfig(config);
      widget.onComplete();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Setup failed: $e'),
            backgroundColor: AppColorScheme.absent,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }
}
