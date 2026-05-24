import '../../domain/entities/attendance_entity.dart';
import '../../../../core/constants/database_constants.dart';

class AttendanceModel {
  final int? id;
  final String date;
  final String? entryTime;
  final String? exitTime;
  final double? totalHours;
  final String status;
  final String? notes;
  final String createdAt;
  final String updatedAt;

  const AttendanceModel({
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

  factory AttendanceModel.fromMap(Map<String, dynamic> map) {
    return AttendanceModel(
      id: map[AttendanceFields.id] as int?,
      date: map[AttendanceFields.date] as String,
      entryTime: map[AttendanceFields.entryTime] as String?,
      exitTime: map[AttendanceFields.exitTime] as String?,
      totalHours: (map[AttendanceFields.totalHours] as num?)?.toDouble(),
      status: map[AttendanceFields.status] as String,
      notes: map[AttendanceFields.notes] as String?,
      createdAt: map[AttendanceFields.createdAt] as String,
      updatedAt: map[AttendanceFields.updatedAt] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) AttendanceFields.id: id,
      AttendanceFields.date: date,
      AttendanceFields.entryTime: entryTime,
      AttendanceFields.exitTime: exitTime,
      AttendanceFields.totalHours: totalHours,
      AttendanceFields.status: status,
      AttendanceFields.notes: notes,
      AttendanceFields.createdAt: createdAt,
      AttendanceFields.updatedAt: updatedAt,
    };
  }

  AttendanceEntity toEntity() {
    return AttendanceEntity(
      id: id,
      date: date,
      entryTime: entryTime,
      exitTime: exitTime,
      totalHours: totalHours,
      status: status,
      notes: notes,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory AttendanceModel.fromEntity(AttendanceEntity entity) {
    return AttendanceModel(
      id: entity.id,
      date: entity.date,
      entryTime: entity.entryTime,
      exitTime: entity.exitTime,
      totalHours: entity.totalHours,
      status: entity.status,
      notes: entity.notes,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }
}
