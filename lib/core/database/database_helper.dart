import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../constants/app_constants.dart';
import 'database_migrations.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final path = join(await getDatabasesPath(), AppConstants.databaseName);
    return await openDatabase(
      path,
      version: AppConstants.databaseVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute(DatabaseMigrations.createAttendanceTable);
    await db.execute(DatabaseMigrations.createLeavesTable);
    await db.execute(DatabaseMigrations.createSalaryConfigTable);
    await db.execute(DatabaseMigrations.createSalaryRecordsTable);
    await db.execute(DatabaseMigrations.createRemindersTable);

    await db.execute(DatabaseMigrations.createAttendanceDateIndex);
    await db.execute(DatabaseMigrations.createLeavesStatusIndex);
    await db.execute(DatabaseMigrations.createSalaryRecordsMonthIndex);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {}

  Future<void> close() async {
    final db = await database;
    await db.close();
    _database = null;
  }
}
