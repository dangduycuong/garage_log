import 'package:sqflite/sqflite.dart';
import 'package:garage_log/data/database/app_database.dart';
import 'package:garage_log/data/database/tables/service_records_table.dart';
import 'package:garage_log/data/models/service_record_model.dart';

class ServiceRecordRepository {
  final AppDatabase _dbProvider;

  ServiceRecordRepository({AppDatabase? dbProvider})
    : _dbProvider = dbProvider ?? AppDatabase.instance;

  Future<List<ServiceRecordModel>> getRecordsByVehicle(String vehicleId) async {
    final db = await _dbProvider.database;
    final maps = await db.query(
      ServiceRecordsTable.tableName,
      where: '${ServiceRecordsTable.colVehicleId} = ?',
      whereArgs: [vehicleId],
      orderBy: '${ServiceRecordsTable.colServiceDate} DESC',
    );
    return maps.map((map) => ServiceRecordModel.fromMap(map)).toList();
  }

  Future<List<ServiceRecordModel>> getAllRecords() async {
    final db = await _dbProvider.database;
    final maps = await db.query(
      ServiceRecordsTable.tableName,
      orderBy: '${ServiceRecordsTable.colServiceDate} DESC',
    );
    return maps.map((map) => ServiceRecordModel.fromMap(map)).toList();
  }

  Future<void> insertRecord(ServiceRecordModel record) async {
    final db = await _dbProvider.database;
    await db.insert(
      ServiceRecordsTable.tableName,
      record.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> updateRecord(ServiceRecordModel record) async {
    final db = await _dbProvider.database;
    await db.update(
      ServiceRecordsTable.tableName,
      record.toMap(),
      where: '${ServiceRecordsTable.colId} = ?',
      whereArgs: [record.id],
    );
  }

  Future<void> deleteRecord(String id) async {
    final db = await _dbProvider.database;
    await db.delete(
      ServiceRecordsTable.tableName,
      where: '${ServiceRecordsTable.colId} = ?',
      whereArgs: [id],
    );
  }
}
