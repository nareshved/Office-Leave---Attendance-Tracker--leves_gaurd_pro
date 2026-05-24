class AttendanceEntity {
  final int? id;
  final String date;
  final String? entryTime;
  final String? exitTime;
  final double? totalHours;
  final String status;
  final String? notes;
  final String createdAt;
  final String updatedAt;

  const AttendanceEntity({
    this.id,
    required this.date,
    this.entryTime,
    this.exitTime,
    this.totalHours,
    required this.status,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  AttendanceEntity copyWith({
    int? id,
    String? date,
    String? entryTime,
    String? exitTime,
    double? totalHours,
    String? status,
    String? notes,
    String? createdAt,
    String? updatedAt,
  }) {
    return AttendanceEntity(
      id: id ?? this.id,
      date: date ?? this.date,
      entryTime: entryTime ?? this.entryTime,
      exitTime: exitTime ?? this.exitTime,
      totalHours: totalHours ?? this.totalHours,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
