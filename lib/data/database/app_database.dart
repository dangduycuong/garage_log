import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:garage_log/core/constants/app_constants.dart';
import 'package:garage_log/data/database/tables/reminders_table.dart';
import 'package:garage_log/data/database/tables/service_records_table.dart';
import 'package:garage_log/data/database/tables/vehicles_table.dart';

class AppDatabase {
  AppDatabase._();

  static final AppDatabase instance = AppDatabase._();
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, AppConstants.databaseName);

    return openDatabase(
      path,
      version: AppConstants.databaseVersion,
      onConfigure: _onConfigure,
      onCreate: _onCreate,
    );
  }

  Future<void> _onConfigure(Database db) async {
    await db.execute('PRAGMA foreign_keys = ON');
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute(VehiclesTable.createTableSql);
    await db.execute(ServiceRecordsTable.createTableSql);
    await db.execute(RemindersTable.createTableSql);
  }

  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }
}
