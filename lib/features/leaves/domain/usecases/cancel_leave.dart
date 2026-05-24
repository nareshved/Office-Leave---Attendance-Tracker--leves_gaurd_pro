import '../repositories/leave_repository.dart';

class CancelLeave {
  final LeaveRepository _repository;
  CancelLeave(this._repository);

  Future<void> call(int leaveId) async {
    await _repository.cancelLeave(leaveId);
  }
}
