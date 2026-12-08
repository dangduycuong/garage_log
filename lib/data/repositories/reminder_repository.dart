import 'package:sqflite/sqflite.dart';
import 'package:garage_log/data/database/app_database.dart';
import 'package:garage_log/data/database/tables/reminders_table.dart';
import 'package:garage_log/data/models/reminder_model.dart';

class ReminderRepository {
  final AppDatabase _dbProvider;

  ReminderRepository({AppDatabase? dbProvider})
    : _dbProvider = dbProvider ?? AppDatabase.instance;

  Future<List<ReminderModel>> getAllReminders() async {
    final db = await _dbProvider.database;
    final maps = await db.query(
      RemindersTable.tableName,
      orderBy:
          '${RemindersTable.colIsCompleted} ASC, ${RemindersTable.colDueDate} ASC',
    );
    return maps.map((map) => ReminderModel.fromMap(map)).toList();
  }

  Future<List<ReminderModel>> getRemindersByVehicle(String vehicleId) async {
    final db = await _dbProvider.database;
    final maps = await db.query(
      RemindersTable.tableName,
      where: '${RemindersTable.colVehicleId} = ?',
      whereArgs: [vehicleId],
      orderBy:
          '${RemindersTable.colIsCompleted} ASC, ${RemindersTable.colDueDate} ASC',
    );
    return maps.map((map) => ReminderModel.fromMap(map)).toList();
  }

  Future<void> insertReminder(ReminderModel reminder) async {
    final db = await _dbProvider.database;
    await db.insert(
      RemindersTable.tableName,
      reminder.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> updateReminder(ReminderModel reminder) async {
    final db = await _dbProvider.database;
    await db.update(
      RemindersTable.tableName,
      reminder.toMap(),
      where: '${RemindersTable.colId} = ?',
      whereArgs: [reminder.id],
    );
  }

  Future<void> deleteReminder(String id) async {
    final db = await _dbProvider.database;
    await db.delete(
      RemindersTable.tableName,
      where: '${RemindersTable.colId} = ?',
      whereArgs: [id],
    );
  }
}
