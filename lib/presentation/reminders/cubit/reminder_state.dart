import 'package:equatable/equatable.dart';
import 'package:garage_log/data/models/reminder_model.dart';
import 'package:garage_log/data/models/vehicle_model.dart';

class ReminderState extends Equatable {
  final List<ReminderModel> reminders;
  final Map<String, VehicleModel> vehicleMap;
  final bool isLoading;
  final String? errorMessage;

  const ReminderState({
    this.reminders = const [],
    this.vehicleMap = const {},
    this.isLoading = false,
    this.errorMessage,
  });

  List<ReminderModel> get activeReminders =>
      reminders.where((r) => !r.isCompleted).toList();

  List<ReminderModel> get completedReminders =>
      reminders.where((r) => r.isCompleted).toList();

  ReminderState copyWith({
    List<ReminderModel>? reminders,
    Map<String, VehicleModel>? vehicleMap,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return ReminderState(
      reminders: reminders ?? this.reminders,
      vehicleMap: vehicleMap ?? this.vehicleMap,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [reminders, vehicleMap, isLoading, errorMessage];
}
