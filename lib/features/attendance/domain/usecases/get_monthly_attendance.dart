import '../entities/attendance_entity.dart';
import '../repositories/attendance_repository.dart';

class GetMonthlyAttendance {
  final AttendanceRepository _repository;
  GetMonthlyAttendance(this._repository);

  Future<List<AttendanceEntity>> call(int month, int year) async {
    return await _repository.getMonthlyAttendance(month, year);
  }
}
