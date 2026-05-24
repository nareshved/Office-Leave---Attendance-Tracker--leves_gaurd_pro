import '../../domain/entities/leave_entity.dart';

abstract class LeaveState {}

class LeaveInitial extends LeaveState {}

class LeaveLoading extends LeaveState {}

class LeavesLoaded extends LeaveState {
  final List<LeaveEntity> leaves;
  LeavesLoaded(this.leaves);
}

class LeaveBalanceLoaded extends LeaveState {
  final Map<String, int> balance;
  LeaveBalanceLoaded(this.balance);
}

class LeaveError extends LeaveState {
  final String message;
  LeaveError(this.message);
}

class LeaveActionSuccess extends LeaveState {
  final String message;
  LeaveActionSuccess(this.message);
}
