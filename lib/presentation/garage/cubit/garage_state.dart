import 'package:equatable/equatable.dart';
import 'package:garage_log/data/models/vehicle_summary.dart';

class GarageState extends Equatable {
  final List<VehicleSummary> vehicles;
  final bool isLoading;
  final String? errorMessage;

  const GarageState({
    this.vehicles = const [],
    this.isLoading = false,
    this.errorMessage,
  });

  double get totalGarageSpent =>
      vehicles.fold(0.0, (sum, item) => sum + item.totalSpent);

  int get totalRecordsCount =>
      vehicles.fold(0, (sum, item) => sum + item.recordCount);

  GarageState copyWith({
    List<VehicleSummary>? vehicles,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return GarageState(
      vehicles: vehicles ?? this.vehicles,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [vehicles, isLoading, errorMessage];
}
