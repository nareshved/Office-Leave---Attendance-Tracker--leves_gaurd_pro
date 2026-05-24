import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/calculate_monthly_salary.dart';
import '../../domain/usecases/get_salary_history.dart';
import '../../domain/usecases/update_salary_config.dart';
import 'salary_event.dart';
import 'salary_state.dart';

class SalaryBloc extends Bloc<SalaryEvent, SalaryState> {
  final CalculateMonthlySalary _calculateMonthlySalary;
  final GetSalaryHistory _getSalaryHistory;
  final UpdateSalaryConfig _updateSalaryConfig;

  SalaryBloc({
    required CalculateMonthlySalary calculateMonthlySalary,
    required GetSalaryHistory getSalaryHistory,
    required UpdateSalaryConfig updateSalaryConfig,
  })  : _calculateMonthlySalary = calculateMonthlySalary,
        _getSalaryHistory = getSalaryHistory,
        _updateSalaryConfig = updateSalaryConfig,
        super(SalaryInitial()) {
    on<LoadSalary>(_onLoadSalary);
    on<CalculateSalary>(_onCalculateSalary);
    on<LoadSalaryHistory>(_onLoadSalaryHistory);
    on<UpdateSalaryConfigEvent>(_onUpdateSalaryConfig);
  }

  Future<void> _onLoadSalary(
    LoadSalary event,
    Emitter<SalaryState> emit,
  ) async {
    emit(SalaryLoading());
    try {
      final salary = await _calculateMonthlySalary.call(
        event.month,
        event.year,
      );
      emit(SalaryLoaded(salary, event.month, event.year));
    } catch (e) {
      emit(SalaryError('Failed to load salary'));
    }
  }

  Future<void> _onCalculateSalary(
    CalculateSalary event,
    Emitter<SalaryState> emit,
  ) async {
    emit(SalaryLoading());
    try {
      final salary = await _calculateMonthlySalary.call(
        event.month,
        event.year,
      );
      emit(SalaryLoaded(salary, event.month, event.year));
    } catch (e) {
      emit(SalaryError('Failed to calculate salary'));
    }
  }

  Future<void> _onLoadSalaryHistory(
    LoadSalaryHistory event,
    Emitter<SalaryState> emit,
  ) async {
    emit(SalaryLoading());
    try {
      final history = await _getSalaryHistory.call();
      emit(SalaryHistoryLoaded(history));
    } catch (e) {
      emit(SalaryError('Failed to load salary history'));
    }
  }

  Future<void> _onUpdateSalaryConfig(
    UpdateSalaryConfigEvent event,
    Emitter<SalaryState> emit,
  ) async {
    try {
      await _updateSalaryConfig.call(event.config);
      emit(SalaryActionSuccess('Salary configuration updated'));
    } catch (e) {
      emit(SalaryError('Failed to update salary config'));
    }
  }
}
