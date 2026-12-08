import 'package:equatable/equatable.dart';
import 'package:garage_log/data/models/vehicle_model.dart';

class VehicleSummary extends Equatable {
  final VehicleModel vehicle;
  final double totalSpent;
  final int recordCount;
  final DateTime? lastServiceDate;

  const VehicleSummary({
    required this.vehicle,
    required this.totalSpent,
    required this.recordCount,
    this.lastServiceDate,
  });

  @override
  List<Object?> get props => [
    vehicle,
    totalSpent,
    recordCount,
    lastServiceDate,
  ];
}
