import '../repositories/leave_repository.dart';

class GetLeaveBalance {
  final LeaveRepository _repository;
  GetLeaveBalance(this._repository);

  Future<Map<String, int>> call() async {
    return await _repository.getLeaveBalance();
  }
}
