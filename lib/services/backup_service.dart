import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:garage_log/data/models/reminder_model.dart';
import 'package:garage_log/data/models/service_record_model.dart';
import 'package:garage_log/data/models/vehicle_model.dart';
import 'package:garage_log/data/repositories/reminder_repository.dart';
import 'package:garage_log/data/repositories/service_record_repository.dart';
import 'package:garage_log/data/repositories/vehicle_repository.dart';

class BackupService {
  final VehicleRepository _vehicleRepo;
  final ServiceRecordRepository _recordRepo;
  final ReminderRepository _reminderRepo;

  BackupService({
    VehicleRepository? vehicleRepo,
    ServiceRecordRepository? recordRepo,
    ReminderRepository? reminderRepo,
  }) : _vehicleRepo = vehicleRepo ?? VehicleRepository(),
       _recordRepo = recordRepo ?? ServiceRecordRepository(),
       _reminderRepo = reminderRepo ?? ReminderRepository();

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

    for (final vehicle in vehiclesList) {
      await _vehicleRepo.insertVehicle(vehicle);
    }
    for (final record in recordsList) {
      await _recordRepo.insertRecord(record);
    }
    for (final reminder in remindersList) {
      await _reminderRepo.insertReminder(reminder);
    }
  }
}
