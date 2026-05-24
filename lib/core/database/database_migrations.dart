class DatabaseMigrations {
  static const String createAttendanceTable = '''
    CREATE TABLE attendance (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      date TEXT NOT NULL UNIQUE,
      entry_time TEXT,
      exit_time TEXT,
      total_hours REAL,
      status TEXT NOT NULL,
      notes TEXT,
      created_at TEXT NOT NULL,
      updated_at TEXT NOT NULL
    )
  ''';

  static const String createLeavesTable = '''
    CREATE TABLE leaves (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      start_date TEXT NOT NULL,
      end_date TEXT NOT NULL,
      leave_type TEXT NOT NULL,
      reason TEXT,
      status TEXT NOT NULL DEFAULT 'pending',
      half_day INTEGER DEFAULT 0,
      created_at TEXT NOT NULL,
      updated_at TEXT NOT NULL
    )
  ''';

  static const String createSalaryConfigTable = '''
    CREATE TABLE salary_config (
      id INTEGER PRIMARY KEY CHECK (id = 1),
      monthly_salary REAL NOT NULL,
      working_days_per_month INTEGER DEFAULT 22,
      working_hours_per_day REAL DEFAULT 8.0,
      paid_leaves_allowed INTEGER DEFAULT 12,
      sick_leaves_allowed INTEGER DEFAULT 6,
      casual_leaves_allowed INTEGER DEFAULT 6,
      unpaid_leave_deduction_rate REAL DEFAULT 1.0,
      half_day_deduction_rate REAL DEFAULT 0.5,
      currency TEXT DEFAULT 'INR',
      updated_at TEXT NOT NULL
    )
  ''';

  static const String createSalaryRecordsTable = '''
    CREATE TABLE salary_records (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      month_year TEXT NOT NULL UNIQUE,
      base_salary REAL NOT NULL,
      total_working_days INTEGER NOT NULL,
      actual_working_days INTEGER NOT NULL,
      paid_leaves_taken INTEGER DEFAULT 0,
      unpaid_leaves_taken INTEGER DEFAULT 0,
      half_days_taken INTEGER DEFAULT 0,
      late_days INTEGER DEFAULT 0,
      total_deductions REAL DEFAULT 0,
      net_salary REAL NOT NULL,
      calculated_at TEXT NOT NULL
    )
  ''';

  static const String createRemindersTable = '''
    CREATE TABLE reminders (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT NOT NULL,
      description TEXT,
      reminder_time TEXT NOT NULL,
      reminder_type TEXT NOT NULL,
      is_active INTEGER DEFAULT 1,
      created_at TEXT NOT NULL
    )
  ''';

  static const String createAttendanceDateIndex = '''
    CREATE INDEX IF NOT EXISTS idx_attendance_date ON attendance(date)
  ''';

  static const String createLeavesStatusIndex = '''
    CREATE INDEX IF NOT EXISTS idx_leaves_status ON leaves(status)
  ''';

  static const String createSalaryRecordsMonthIndex = '''
    CREATE INDEX IF NOT EXISTS idx_salary_records_month ON salary_records(month_year)
  ''';
}
