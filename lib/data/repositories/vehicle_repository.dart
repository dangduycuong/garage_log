import 'package:sqflite/sqflite.dart';
import 'package:garage_log/data/database/app_database.dart';
import 'package:garage_log/data/database/tables/service_records_table.dart';
import 'package:garage_log/data/database/tables/vehicles_table.dart';
import 'package:garage_log/data/models/vehicle_model.dart';
import 'package:garage_log/data/models/vehicle_summary.dart';

class VehicleRepository {
  final AppDatabase _dbProvider;

  VehicleRepository({AppDatabase? dbProvider})
    : _dbProvider = dbProvider ?? AppDatabase.instance;

  Future<List<VehicleModel>> getAllVehicles() async {
    final db = await _dbProvider.database;
    final maps = await db.query(
      VehiclesTable.tableName,
      orderBy: '${VehiclesTable.colCreatedAt} ASC',
    );
    return maps.map((map) => VehicleModel.fromMap(map)).toList();
  }

  Future<List<VehicleSummary>> getAllVehicleSummaries() async {
    final vehicles = await getAllVehicles();
    final db = await _dbProvider.database;
    final List<VehicleSummary> summaries = [];

    for (final vehicle in vehicles) {
      final result = await db.rawQuery(
        '''
        SELECT 
          COALESCE(SUM(${ServiceRecordsTable.colCost}), 0) as total_spent,
          COUNT(${ServiceRecordsTable.colId}) as record_count,
          MAX(${ServiceRecordsTable.colServiceDate}) as last_service_date
        FROM ${ServiceRecordsTable.tableName}
        WHERE ${ServiceRecordsTable.colVehicleId} = ?
      ''',
        [vehicle.id],
      );

      final row = result.first;
      final lastDateStr = row['last_service_date'] as String?;

      summaries.add(
        VehicleSummary(
          vehicle: vehicle,
          totalSpent: (row['total_spent'] as num?)?.toDouble() ?? 0.0,
          recordCount: (row['record_count'] as int?) ?? 0,
          lastServiceDate: lastDateStr != null
              ? DateTime.tryParse(lastDateStr)
              : null,
        ),
      );
    }

    return summaries;
  }

  Future<VehicleModel?> getVehicleById(String id) async {
    final db = await _dbProvider.database;
    final maps = await db.query(
      VehiclesTable.tableName,
      where: '${VehiclesTable.colId} = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (maps.isEmpty) return null;
    return VehicleModel.fromMap(maps.first);
  }

  Future<void> insertVehicle(VehicleModel vehicle) async {
    final db = await _dbProvider.database;
    await db.insert(
      VehiclesTable.tableName,
      vehicle.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> updateVehicle(VehicleModel vehicle) async {
    final db = await _dbProvider.database;
    await db.update(
      VehiclesTable.tableName,
      vehicle.toMap(),
      where: '${VehiclesTable.colId} = ?',
      whereArgs: [vehicle.id],
    );
  }

  Future<void> deleteVehicle(String id) async {
    final db = await _dbProvider.database;
    await db.delete(
      VehiclesTable.tableName,
      where: '${VehiclesTable.colId} = ?',
      whereArgs: [id],
    );
  }
}
