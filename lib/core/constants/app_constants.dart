class AppConstants {
  static const String appName = 'LeaveGuard Pro';
  static const String databaseName = 'leave_guard.db';
  static const int databaseVersion = 1;

  static const int defaultWorkingHours = 8;
  static const int defaultWorkingDays = 22;
  static const int defaultPaidLeaves = 12;
  static const int defaultSickLeaves = 6;
  static const int defaultCasualLeaves = 6;
  static const double defaultMonthlySalary = 50000.0;

  static const double lateDeductionRate = 0.1;
  static const double unpaidLeaveDeductionRate = 1.0;
  static const double halfDayDeductionRate = 0.5;

  static const int notificationEntryId = 1;
  static const int notificationExitId = 2;
  static const int notificationLeaveBalanceId = 3;
  static const int notificationSalaryId = 4;

  static const String dateFormat = 'yyyy-MM-dd';
  static const String dateTimeFormat = 'yyyy-MM-ddTHH:mm:ss';
  static const String timeFormat = 'HH:mm';
}
