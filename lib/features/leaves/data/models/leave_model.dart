import '../../domain/entities/leave_entity.dart';
import '../../../../core/constants/database_constants.dart';

class LeaveModel {
  final int? id;
  final String startDate;
  final String endDate;
  final String leaveType;
  final String? reason;
  final String status;
  final int halfDay;
  final String createdAt;
  final String updatedAt;

  const LeaveModel({
    this.id,
    required this.startDate,
    required this.endDate,
    required this.leaveType,
    this.reason,
    required this.status,
    this.halfDay = 0,
    required this.createdAt,
    required this.updatedAt,
  });

  factory LeaveModel.fromMap(Map<String, dynamic> map) {
    return LeaveModel(
      id: map[LeaveFields.id] as int?,
      startDate: map[LeaveFields.startDate] as String,
      endDate: map[LeaveFields.endDate] as String,
      leaveType: map[LeaveFields.leaveType] as String,
      reason: map[LeaveFields.reason] as String?,
      status: map[LeaveFields.status] as String,
      halfDay: map[LeaveFields.halfDay] as int? ?? 0,
      createdAt: map[LeaveFields.createdAt] as String,
      updatedAt: map[LeaveFields.updatedAt] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) LeaveFields.id: id,
      LeaveFields.startDate: startDate,
      LeaveFields.endDate: endDate,
      LeaveFields.leaveType: leaveType,
      LeaveFields.reason: reason,
      LeaveFields.status: status,
      LeaveFields.halfDay: halfDay,
      LeaveFields.createdAt: createdAt,
      LeaveFields.updatedAt: updatedAt,
    };
  }

  LeaveEntity toEntity() {
    return LeaveEntity(
      id: id,
      startDate: startDate,
      endDate: endDate,
      leaveType: leaveType,
      reason: reason,
      status: status,
      halfDay: halfDay,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory LeaveModel.fromEntity(LeaveEntity entity) {
    return LeaveModel(
      id: entity.id,
      startDate: entity.startDate,
      endDate: entity.endDate,
      leaveType: entity.leaveType,
      reason: entity.reason,
      status: entity.status,
      halfDay: entity.halfDay,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }
}
