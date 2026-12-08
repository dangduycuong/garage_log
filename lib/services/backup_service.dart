import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:garage_log/data/models/reminder_model.dart';
import 'package:garage_log/data/models/service_record_model.dart';
import 'package:garage_log/data/models/vehicle_model.dart';
import 'package:garage_log/data/repositories/reminder_repository.dart';
import 'package:garage_log/data/repositories/service_record_repository.dart';
import 'package:garage_log/data/repositories/vehicle_repository.dart';
import 'package:garage_log/services/notification_service.dart';

class BackupService {
  final VehicleRepository _vehicleRepo;
  final ServiceRecordRepository _recordRepo;
  final ReminderRepository _reminderRepo;
  final NotificationService _notificationService;

  BackupService({
    VehicleRepository? vehicleRepo,
    ServiceRecordRepository? recordRepo,
    ReminderRepository? reminderRepo,
    NotificationService? notificationService,
  }) : _vehicleRepo = vehicleRepo ?? VehicleRepository(),
       _recordRepo = recordRepo ?? ServiceRecordRepository(),
       _reminderRepo = reminderRepo ?? ReminderRepository(),
       _notificationService =
           notificationService ?? NotificationService.instance;

  Future<void> exportBackupJson({Rect? sharePositionOrigin}) async {
    final vehicles = await _vehicleRepo.getAllVehicles();
    final records = await _recordRepo.getAllRecords();
    final reminders = await _reminderRepo.getAllReminders();

    final Map<String, dynamic> backupPayload = {
      'app': 'GarageLog',
      'version': 1,
      'exported_at': DateTime.now().toIso8601String(),
      'vehicles': vehicles.map((v) => v.toMap()).toList(),
      'service_records': records.map((r) => r.toMap()).toList(),
      'reminders': reminders.map((rem) => rem.toMap()).toList(),
    };

    final String jsonString = const JsonEncoder.withIndent('  ')
        .convert(backupPayload);

    final Directory tempDir = await getTemporaryDirectory();
    final String timestamp = DateTime.now().toIso8601String().split('T').first;
    final String filePath = path.join(
      tempDir.path,
      'garagelog_backup_$timestamp.json',
    );

    final File backupFile = File(filePath);
    await backupFile.writeAsString(jsonString);

    await Share.shareXFiles(
      [XFile(filePath)],
      subject: 'GarageLog Data Backup ($timestamp)',
      sharePositionOrigin: sharePositionOrigin,
    );
  }

  Future<bool> pickAndImportBackupJson() async {
    final FilePickerResult? result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );

    if (result == null || result.files.single.path == null) {
      return false;
    }

    final File file = File(result.files.single.path!);
    final String jsonContent = await file.readAsString();
    await importBackupJson(jsonContent);
    return true;
  }

  Future<void> importBackupJson(String jsonContent) async {
    final Map<String, dynamic> decoded =
        jsonDecode(jsonContent) as Map<String, dynamic>;

    if (decoded['app'] != 'GarageLog') {
      throw const FormatException('Invalid GarageLog backup file.');
    }

    final vehiclesList = (decoded['vehicles'] as List<dynamic>? ?? [])
        .map((item) => VehicleModel.fromMap(item as Map<String, dynamic>))
        .toList();

    final recordsList = (decoded['service_records'] as List<dynamic>? ?? [])
        .map((item) => ServiceRecordModel.fromMap(item as Map<String, dynamic>))
        .toList();

    final remindersList = (decoded['reminders'] as List<dynamic>? ?? [])
        .map((item) => ReminderModel.fromMap(item as Map<String, dynamic>))
        .toList();

    final Map<String, VehicleModel> vehicleMap = {
      for (final v in vehiclesList) v.id: v,
    };

    for (final vehicle in vehiclesList) {
      await _vehicleRepo.insertVehicle(vehicle);
    }
    for (final record in recordsList) {
      await _recordRepo.insertRecord(record);
    }
    for (final reminder in remindersList) {
      await _reminderRepo.insertReminder(reminder);
      if (!reminder.isCompleted) {
        final v = vehicleMap[reminder.vehicleId];
        final label = v != null ? '${v.year} ${v.name}' : 'Your vehicle';
        await _notificationService.scheduleReminder(
          notificationId: reminder.notificationId,
          title: 'Maintenance Due: ${reminder.title}',
          body: 'Scheduled service reminder for $label.',
          scheduledDate: reminder.dueDate,
        );
      }
    }
  }
}
