import '../entities/leave_entity.dart';
import '../repositories/leave_repository.dart';

class ApplyLeave {
  final LeaveRepository _repository;
  ApplyLeave(this._repository);

  Future<void> call(LeaveEntity leave) async {
    await _repository.applyLeave(leave);
  }
}
