import 'package:garage_log/data/database/tables/vehicles_table.dart';

class RemindersTable {
  RemindersTable._();

  static const String tableName = 'reminders';

  static const String colId = 'id';
  static const String colVehicleId = 'vehicle_id';
  static const String colCategoryId = 'category_id';
  static const String colTitle = 'title';
  static const String colDueDate = 'due_date';
  static const String colDueOdometer = 'due_odometer';
  static const String colNotificationId = 'notification_id';
  static const String colIsCompleted = 'is_completed';
  static const String colCreatedAt = 'created_at';

  static const String createTableSql =
      '''
    CREATE TABLE $tableName (
      $colId TEXT PRIMARY KEY,
      $colVehicleId TEXT NOT NULL,
      $colCategoryId TEXT NOT NULL,
      $colTitle TEXT NOT NULL,
      $colDueDate TEXT NOT NULL,
      $colDueOdometer INTEGER,
      $colNotificationId INTEGER NOT NULL,
      $colIsCompleted INTEGER NOT NULL DEFAULT 0,
      $colCreatedAt TEXT NOT NULL,
      FOREIGN KEY ($colVehicleId) REFERENCES ${VehiclesTable.tableName} (${VehiclesTable.colId}) ON DELETE CASCADE
    )
  ''';
}
