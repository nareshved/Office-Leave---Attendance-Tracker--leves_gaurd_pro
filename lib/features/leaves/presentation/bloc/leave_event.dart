import '../../../leaves/domain/entities/leave_entity.dart';

abstract class LeaveEvent {}

class LoadLeaves extends LeaveEvent {
  final int? month;
  final int? year;
  LoadLeaves({this.month, this.year});
}

class ApplyLeaveEvent extends LeaveEvent {
  final LeaveEntity leave;
  ApplyLeaveEvent(this.leave);
}

class LoadLeaveBalance extends LeaveEvent {}

class CancelLeaveEvent extends LeaveEvent {
  final int leaveId;
  CancelLeaveEvent(this.leaveId);
}
