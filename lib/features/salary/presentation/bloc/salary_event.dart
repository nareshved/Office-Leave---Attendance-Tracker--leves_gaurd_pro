import '../../../salary/domain/entities/salary_config_entity.dart';

abstract class SalaryEvent {}

class LoadSalary extends SalaryEvent {
  final int month;
  final int year;
  LoadSalary(this.month, this.year);
}

class CalculateSalary extends SalaryEvent {
  final int month;
  final int year;
  CalculateSalary(this.month, this.year);
}

class LoadSalaryHistory extends SalaryEvent {}

class LoadSalaryConfig extends SalaryEvent {}

class UpdateSalaryConfigEvent extends SalaryEvent {
  final SalaryConfigEntity config;
  UpdateSalaryConfigEvent(this.config);
}
