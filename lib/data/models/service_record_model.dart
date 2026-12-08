import 'package:equatable/equatable.dart';
import 'package:garage_log/data/database/tables/service_records_table.dart';

class ServiceRecordModel extends Equatable {
  final String id;
  final String vehicleId;
  final String categoryId;
  final String title;
  final DateTime serviceDate;
  final int odometer;
  final double cost;
  final String? notes;
  final String? receiptPath;
  final DateTime createdAt;

  const ServiceRecordModel({
    required this.id,
    required this.vehicleId,
    required this.categoryId,
    required this.title,
    required this.serviceDate,
    required this.odometer,
    required this.cost,
    this.notes,
    this.receiptPath,
    required this.createdAt,
  });

  factory ServiceRecordModel.fromMap(Map<String, dynamic> map) {
    return ServiceRecordModel(
      id: map[ServiceRecordsTable.colId] as String,
      vehicleId: map[ServiceRecordsTable.colVehicleId] as String,
      categoryId: map[ServiceRecordsTable.colCategoryId] as String,
      title: map[ServiceRecordsTable.colTitle] as String,
      serviceDate: DateTime.parse(
        map[ServiceRecordsTable.colServiceDate] as String,
      ),
      odometer: map[ServiceRecordsTable.colOdometer] as int? ?? 0,
      cost: (map[ServiceRecordsTable.colCost] as num?)?.toDouble() ?? 0.0,
      notes: map[ServiceRecordsTable.colNotes] as String?,
      receiptPath: map[ServiceRecordsTable.colReceiptPath] as String?,
      createdAt: DateTime.parse(
        map[ServiceRecordsTable.colCreatedAt] as String,
      ),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      ServiceRecordsTable.colId: id,
      ServiceRecordsTable.colVehicleId: vehicleId,
      ServiceRecordsTable.colCategoryId: categoryId,
      ServiceRecordsTable.colTitle: title,
      ServiceRecordsTable.colServiceDate: serviceDate.toIso8601String(),
      ServiceRecordsTable.colOdometer: odometer,
      ServiceRecordsTable.colCost: cost,
      ServiceRecordsTable.colNotes: notes,
      ServiceRecordsTable.colReceiptPath: receiptPath,
      ServiceRecordsTable.colCreatedAt: createdAt.toIso8601String(),
    };
  }

  ServiceRecordModel copyWith({
    String? id,
    String? vehicleId,
    String? categoryId,
    String? title,
    DateTime? serviceDate,
    int? odometer,
    double? cost,
    String? notes,
    String? receiptPath,
    DateTime? createdAt,
  }) {
    return ServiceRecordModel(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      categoryId: categoryId ?? this.categoryId,
      title: title ?? this.title,
      serviceDate: serviceDate ?? this.serviceDate,
      odometer: odometer ?? this.odometer,
      cost: cost ?? this.cost,
      notes: notes ?? this.notes,
      receiptPath: receiptPath ?? this.receiptPath,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    vehicleId,
    categoryId,
    title,
    serviceDate,
    odometer,
    cost,
    notes,
    receiptPath,
    createdAt,
  ];
}
