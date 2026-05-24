import '../repositories/attendance_repository.dart';

class MarkExit {
  final AttendanceRepository _repository;
  MarkExit(this._repository);

  Future<void> call(DateTime timestamp) async {
    await _repository.markExit(timestamp);
  }
}
