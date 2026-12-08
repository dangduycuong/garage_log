import 'package:garage_log/data/database/tables/vehicles_table.dart';

class ServiceRecordsTable {
  ServiceRecordsTable._();

  static const String tableName = 'service_records';

  static const String colId = 'id';
  static const String colVehicleId = 'vehicle_id';
  static const String colCategoryId = 'category_id';
  static const String colTitle = 'title';
  static const String colServiceDate = 'service_date';
  static const String colOdometer = 'odometer';
  static const String colCost = 'cost';
  static const String colNotes = 'notes';
  static const String colReceiptPath = 'receipt_path';
  static const String colCreatedAt = 'created_at';

  static const String createTableSql =
      '''
    CREATE TABLE $tableName (
      $colId TEXT PRIMARY KEY,
      $colVehicleId TEXT NOT NULL,
      $colCategoryId TEXT NOT NULL,
      $colTitle TEXT NOT NULL,
      $colServiceDate TEXT NOT NULL,
      $colOdometer INTEGER NOT NULL DEFAULT 0,
      $colCost REAL NOT NULL DEFAULT 0.0,
      $colNotes TEXT,
      $colReceiptPath TEXT,
      $colCreatedAt TEXT NOT NULL,
      FOREIGN KEY ($colVehicleId) REFERENCES ${VehiclesTable.tableName} (${VehiclesTable.colId}) ON DELETE CASCADE
    )
  ''';
}
