class LeaveEntity {
  final int? id;
  final String startDate;
  final String endDate;
  final String leaveType;
  final String? reason;
  final String status;
  final int halfDay;
  final String createdAt;
  final String updatedAt;

  const LeaveEntity({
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

  LeaveEntity copyWith({
    int? id,
    String? startDate,
    String? endDate,
    String? leaveType,
    String? reason,
    String? status,
    int? halfDay,
    String? createdAt,
    String? updatedAt,
  }) {
    return LeaveEntity(
      id: id ?? this.id,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      leaveType: leaveType ?? this.leaveType,
      reason: reason ?? this.reason,
      status: status ?? this.status,
      halfDay: halfDay ?? this.halfDay,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
