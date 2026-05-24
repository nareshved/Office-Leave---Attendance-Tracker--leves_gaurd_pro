import '../entities/leave_entity.dart';

abstract class LeaveRepository {
  Future<void> applyLeave(LeaveEntity leave);
  Future<List<LeaveEntity>> getLeaves({int? month, int? year});
  Future<Map<String, int>> getLeaveBalance();
  Future<void> cancelLeave(int leaveId);
  Future<void> updateLeave(LeaveEntity leave);
}
