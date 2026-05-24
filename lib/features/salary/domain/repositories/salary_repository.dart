import '../entities/salary_entity.dart';
import '../entities/salary_config_entity.dart';

abstract class SalaryRepository {
  Future<SalaryEntity?> getSalaryRecord(String monthYear);
  Future<SalaryEntity> calculateMonthlySalary(int month, int year);
  Future<List<SalaryEntity>> getSalaryHistory();
  Future<SalaryConfigEntity?> getSalaryConfig();
  Future<bool> isSetupComplete();
  Future<void> updateSalaryConfig(SalaryConfigEntity config);
}
