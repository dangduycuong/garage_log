import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import 'package:garage_log/data/models/reminder_model.dart';
import 'package:garage_log/data/models/vehicle_model.dart';
import 'package:garage_log/data/repositories/reminder_repository.dart';
import 'package:garage_log/data/repositories/vehicle_repository.dart';
import 'package:garage_log/presentation/reminders/cubit/reminder_state.dart';
import 'package:garage_log/services/notification_service.dart';

class ReminderCubit extends Cubit<ReminderState> {
  final ReminderRepository _reminderRepo;
  final VehicleRepository _vehicleRepo;
  final NotificationService _notificationService;
  final Uuid _uuid;

  ReminderCubit({
    ReminderRepository? reminderRepo,
    VehicleRepository? vehicleRepo,
    NotificationService? notificationService,
    Uuid? uuid,
  }) : _reminderRepo = reminderRepo ?? ReminderRepository(),
       _vehicleRepo = vehicleRepo ?? VehicleRepository(),
       _notificationService =
           notificationService ?? NotificationService.instance,
       _uuid = uuid ?? const Uuid(),
       super(const ReminderState());

  Future<void> loadReminders() async {
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final reminders = await _reminderRepo.getAllReminders();
      final vehicles = await _vehicleRepo.getAllVehicles();
      final Map<String, VehicleModel> vMap = {
        for (final v in vehicles) v.id: v,
      };

      emit(
        state.copyWith(
          reminders: reminders,
          vehicleMap: vMap,
          isLoading: false,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Failed to load reminders: ${e.toString()}',
        ),
      );
    }
  }

  Future<void> createReminder({
    required String vehicleId,
    required String categoryId,
    required String title,
    required DateTime dueDate,
    int? dueOdometer,
  }) async {
    final int notificationId = DateTime.now().millisecondsSinceEpoch.remainder(
      100000000,
    );

    final reminder = ReminderModel(
      id: _uuid.v4(),
      vehicleId: vehicleId,
      categoryId: categoryId,
      title: title.trim(),
      dueDate: dueDate,
      dueOdometer: dueOdometer,
      notificationId: notificationId,
      isCompleted: false,
      createdAt: DateTime.now(),
    );

    await _reminderRepo.insertReminder(reminder);

    final vehicle = state.vehicleMap[vehicleId];
    final vehicleLabel = vehicle != null
        ? '${vehicle.year} ${vehicle.name}'
        : 'Your vehicle';

    await _notificationService.scheduleReminder(
      notificationId: notificationId,
      title: 'Maintenance Due: ${reminder.title}',
      body: 'Scheduled service reminder for $vehicleLabel.',
      scheduledDate: dueDate,
    );

    await loadReminders();
  }

  Future<void> toggleCompleted(ReminderModel reminder) async {
    final updated = reminder.copyWith(isCompleted: !reminder.isCompleted);
    await _reminderRepo.updateReminder(updated);

    if (updated.isCompleted) {
      await _notificationService.cancelReminder(reminder.notificationId);
    } else {
      final vehicle = state.vehicleMap[reminder.vehicleId];
      final vehicleLabel = vehicle != null
          ? '${vehicle.year} ${vehicle.name}'
          : 'Your vehicle';
      await _notificationService.scheduleReminder(
        notificationId: reminder.notificationId,
        title: 'Maintenance Due: ${reminder.title}',
        body: 'Scheduled service reminder for $vehicleLabel.',
        scheduledDate: reminder.dueDate,
      );
    }

    await loadReminders();
  }

  Future<void> deleteReminder(ReminderModel reminder) async {
    await _notificationService.cancelReminder(reminder.notificationId);
    await _reminderRepo.deleteReminder(reminder.id);
    await loadReminders();
  }
}
