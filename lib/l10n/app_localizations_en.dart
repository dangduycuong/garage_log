// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'GarageLog';

  @override
  String get garageTitle => 'My Garage';

  @override
  String get addVehicle => 'Add Vehicle';

  @override
  String get editVehicle => 'Edit Vehicle';

  @override
  String get vehicleName => 'Vehicle Name / Model';

  @override
  String get vehicleYear => 'Year';

  @override
  String get licensePlate => 'License Plate (Optional)';

  @override
  String get currentOdometer => 'Current Odometer';

  @override
  String get serviceHistory => 'Service History';

  @override
  String get addServiceRecord => 'Add Service Record';

  @override
  String get serviceDate => 'Service Date';

  @override
  String get serviceCost => 'Total Cost';

  @override
  String get serviceNotes => 'Notes & Parts Replaced';

  @override
  String get attachReceipt => 'Attach Receipt Photo';

  @override
  String get remindersTitle => 'Reminders';

  @override
  String get addReminder => 'Add Reminder';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get languageSetting => 'Language';

  @override
  String get exportPdfReport => 'Export PDF Report';

  @override
  String get backupData => 'Backup & Restore Data';

  @override
  String get upgradePro => 'Upgrade to Pro';

  @override
  String get saveButton => 'Save';

  @override
  String get cancelButton => 'Cancel';

  @override
  String get deleteButton => 'Delete';

  @override
  String get noVehiclesTitle => 'No Vehicles Yet';

  @override
  String get noVehiclesSubtitle =>
      'Add your first vehicle to start tracking maintenance and expenses.';
}
