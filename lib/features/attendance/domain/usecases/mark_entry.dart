import '../repositories/attendance_repository.dart';

class MarkEntry {
  final AttendanceRepository _repository;
  MarkEntry(this._repository);

  Future<void> call(DateTime timestamp) async {
    await _repository.markEntry(timestamp);
  }
}
