import '../entities/leave_entity.dart';
import '../repositories/leave_repository.dart';

class GetLeaves {
  final LeaveRepository _repository;
  GetLeaves(this._repository);

  Future<List<LeaveEntity>> call({int? month, int? year}) async {
    return await _repository.getLeaves(month: month, year: year);
  }
}
