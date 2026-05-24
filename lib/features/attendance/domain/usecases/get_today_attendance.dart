import '../entities/attendance_entity.dart';
import '../repositories/attendance_repository.dart';

class GetTodayAttendance {
  final AttendanceRepository _repository;
  GetTodayAttendance(this._repository);

  Future<AttendanceEntity?> call() async {
    return await _repository.getTodayAttendance();
  }
}
