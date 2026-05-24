import '../entities/salary_entity.dart';
import '../repositories/salary_repository.dart';

class CalculateMonthlySalary {
  final SalaryRepository _repository;
  CalculateMonthlySalary(this._repository);

  Future<SalaryEntity> call(int month, int year) async {
    return await _repository.calculateMonthlySalary(month, year);
  }
}
