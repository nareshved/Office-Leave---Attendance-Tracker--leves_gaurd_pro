import '../entities/salary_config_entity.dart';
import '../repositories/salary_repository.dart';

class UpdateSalaryConfig {
  final SalaryRepository _repository;
  UpdateSalaryConfig(this._repository);

  Future<void> call(SalaryConfigEntity config) async {
    await _repository.updateSalaryConfig(config);
  }
}
