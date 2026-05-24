abstract class Failure {
  final String message;
  const Failure(this.message);
}

class DatabaseFailure extends Failure {
  const DatabaseFailure(super.message);
}

class AttendanceFailure extends Failure {
  const AttendanceFailure(super.message);
}

class LeaveFailure extends Failure {
  const LeaveFailure(super.message);
}

class SalaryFailure extends Failure {
  const SalaryFailure(super.message);
}

class NotificationFailure extends Failure {
  const NotificationFailure(super.message);
}

class CacheFailure extends Failure {
  const CacheFailure(super.message);
}
