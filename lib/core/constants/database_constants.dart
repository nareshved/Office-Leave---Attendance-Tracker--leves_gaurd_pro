class DatabaseConstants {
  static const String tableAttendance = 'attendance';
  static const String tableLeaves = 'leaves';
  static const String tableSalaryConfig = 'salary_config';
  static const String tableSalaryRecords = 'salary_records';
  static const String tableReminders = 'reminders';
}

class AttendanceFields {
  static const String id = 'id';
  static const String date = 'date';
  static const String entryTime = 'entry_time';
  static const String exitTime = 'exit_time';
  static const String totalHours = 'total_hours';
  static const String status = 'status';
  static const String notes = 'notes';
  static const String createdAt = 'created_at';
  static const String updatedAt = 'updated_at';
}

class LeaveFields {
  static const String id = 'id';
  static const String startDate = 'start_date';
  static const String endDate = 'end_date';
  static const String leaveType = 'leave_type';
  static const String reason = 'reason';
  static const String status = 'status';
  static const String halfDay = 'half_day';
  static const String createdAt = 'created_at';
  static const String updatedAt = 'updated_at';
}

class SalaryConfigFields {
  static const String id = 'id';
  static const String monthlySalary = 'monthly_salary';
  static const String workingDaysPerMonth = 'working_days_per_month';
  static const String workingHoursPerDay = 'working_hours_per_day';
  static const String paidLeavesAllowed = 'paid_leaves_allowed';
  static const String sickLeavesAllowed = 'sick_leaves_allowed';
  static const String casualLeavesAllowed = 'casual_leaves_allowed';
  static const String unpaidLeaveDeductionRate = 'unpaid_leave_deduction_rate';
  static const String halfDayDeductionRate = 'half_day_deduction_rate';
  static const String currency = 'currency';
  static const String updatedAt = 'updated_at';
}

class SalaryRecordsFields {
  static const String id = 'id';
  static const String monthYear = 'month_year';
  static const String baseSalary = 'base_salary';
  static const String totalWorkingDays = 'total_working_days';
  static const String actualWorkingDays = 'actual_working_days';
  static const String paidLeavesTaken = 'paid_leaves_taken';
  static const String unpaidLeavesTaken = 'unpaid_leaves_taken';
  static const String halfDaysTaken = 'half_days_taken';
  static const String lateDays = 'late_days';
  static const String totalDeductions = 'total_deductions';
  static const String netSalary = 'net_salary';
  static const String calculatedAt = 'calculated_at';
}

class ReminderFields {
  static const String id = 'id';
  static const String title = 'title';
  static const String description = 'description';
  static const String reminderTime = 'reminder_time';
  static const String reminderType = 'reminder_type';
  static const String isActive = 'is_active';
  static const String createdAt = 'created_at';
}
