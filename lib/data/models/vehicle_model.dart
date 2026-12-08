import 'package:equatable/equatable.dart';
import 'package:garage_log/data/database/tables/vehicles_table.dart';

class VehicleModel extends Equatable {
  final String id;
  final String name;
  final int year;
  final String? licensePlate;
  final int currentOdometer;
  final String distanceUnit;
  final String? imagePath;
  final DateTime createdAt;
  final DateTime updatedAt;

  const VehicleModel({
    required this.id,
    required this.name,
    required this.year,
    this.licensePlate,
    required this.currentOdometer,
    required this.distanceUnit,
    this.imagePath,
    required this.createdAt,
    required this.updatedAt,
  });

  factory VehicleModel.fromMap(Map<String, dynamic> map) {
    return VehicleModel(
      id: map[VehiclesTable.colId] as String,
      name: map[VehiclesTable.colName] as String,
      year: map[VehiclesTable.colYear] as int,
      licensePlate: map[VehiclesTable.colLicensePlate] as String?,
      currentOdometer: map[VehiclesTable.colCurrentOdometer] as int? ?? 0,
      distanceUnit: map[VehiclesTable.colDistanceUnit] as String? ?? 'mi',
      imagePath: map[VehiclesTable.colImagePath] as String?,
      createdAt: DateTime.parse(map[VehiclesTable.colCreatedAt] as String),
      updatedAt: DateTime.parse(map[VehiclesTable.colUpdatedAt] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      VehiclesTable.colId: id,
      VehiclesTable.colName: name,
      VehiclesTable.colYear: year,
      VehiclesTable.colLicensePlate: licensePlate,
      VehiclesTable.colCurrentOdometer: currentOdometer,
      VehiclesTable.colDistanceUnit: distanceUnit,
      VehiclesTable.colImagePath: imagePath,
      VehiclesTable.colCreatedAt: createdAt.toIso8601String(),
      VehiclesTable.colUpdatedAt: updatedAt.toIso8601String(),
    };
  }

  VehicleModel copyWith({
    String? id,
    String? name,
    int? year,
    String? licensePlate,
    int? currentOdometer,
    String? distanceUnit,
    String? imagePath,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return VehicleModel(
      id: id ?? this.id,
      name: name ?? this.name,
      year: year ?? this.year,
      licensePlate: licensePlate ?? this.licensePlate,
      currentOdometer: currentOdometer ?? this.currentOdometer,
      distanceUnit: distanceUnit ?? this.distanceUnit,
      imagePath: imagePath ?? this.imagePath,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    year,
    licensePlate,
    currentOdometer,
    distanceUnit,
    imagePath,
    createdAt,
    updatedAt,
  ];
}
