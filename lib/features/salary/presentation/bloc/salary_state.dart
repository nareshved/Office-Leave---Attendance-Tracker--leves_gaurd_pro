import '../../domain/entities/salary_entity.dart';
import '../../domain/entities/salary_config_entity.dart';

abstract class SalaryState {}

class SalaryInitial extends SalaryState {}

class SalaryLoading extends SalaryState {}

class SalaryLoaded extends SalaryState {
  final SalaryEntity salary;
  final int month;
  final int year;
  SalaryLoaded(this.salary, this.month, this.year);
}

class SalaryHistoryLoaded extends SalaryState {
  final List<SalaryEntity> history;
  SalaryHistoryLoaded(this.history);
}

class SalaryConfigLoaded extends SalaryState {
  final SalaryConfigEntity config;
  SalaryConfigLoaded(this.config);
}

class SalaryError extends SalaryState {
  final String message;
  SalaryError(this.message);
}

class SalaryActionSuccess extends SalaryState {
  final String message;
  SalaryActionSuccess(this.message);
}
