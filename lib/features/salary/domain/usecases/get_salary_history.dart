import '../entities/salary_entity.dart';
import '../repositories/salary_repository.dart';

class GetSalaryHistory {
  final SalaryRepository _repository;
  GetSalaryHistory(this._repository);

  Future<List<SalaryEntity>> call() async {
    return await _repository.getSalaryHistory();
  }
}
