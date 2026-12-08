import 'package:equatable/equatable.dart';
import 'package:garage_log/data/models/service_record_model.dart';
import 'package:garage_log/data/models/vehicle_model.dart';

class ServiceHistoryState extends Equatable {
  final VehicleModel vehicle;
  final List<ServiceRecordModel> records;
  final bool isLoading;
  final bool isExporting;
  final String? errorMessage;

  const ServiceHistoryState({
    required this.vehicle,
    this.records = const [],
    this.isLoading = false,
    this.isExporting = false,
    this.errorMessage,
  });

  double get totalCost => records.fold(0.0, (sum, record) => sum + record.cost);

  ServiceHistoryState copyWith({
    VehicleModel? vehicle,
    List<ServiceRecordModel>? records,
    bool? isLoading,
    bool? isExporting,
    String? errorMessage,
    bool clearError = false,
  }) {
    return ServiceHistoryState(
      vehicle: vehicle ?? this.vehicle,
      records: records ?? this.records,
      isLoading: isLoading ?? this.isLoading,
      isExporting: isExporting ?? this.isExporting,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
    vehicle,
    records,
    isLoading,
    isExporting,
    errorMessage,
  ];
}
