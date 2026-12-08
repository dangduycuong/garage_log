class VehiclesTable {
  VehiclesTable._();

  static const String tableName = 'vehicles';

  static const String colId = 'id';
  static const String colName = 'name';
  static const String colYear = 'year';
  static const String colLicensePlate = 'license_plate';
  static const String colCurrentOdometer = 'current_odometer';
  static const String colDistanceUnit = 'distance_unit';
  static const String colImagePath = 'image_path';
  static const String colCreatedAt = 'created_at';
  static const String colUpdatedAt = 'updated_at';

  static const String createTableSql =
      '''
    CREATE TABLE $tableName (
      $colId TEXT PRIMARY KEY,
      $colName TEXT NOT NULL,
      $colYear INTEGER NOT NULL,
      $colLicensePlate TEXT,
      $colCurrentOdometer INTEGER NOT NULL DEFAULT 0,
      $colDistanceUnit TEXT NOT NULL DEFAULT 'mi',
      $colImagePath TEXT,
      $colCreatedAt TEXT NOT NULL,
      $colUpdatedAt TEXT NOT NULL
    )
  ''';
}
