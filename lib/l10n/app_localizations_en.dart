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

  @override
  String get vehiclesStatLabel => 'Vehicles';

  @override
  String get servicesStatLabel => 'Services';

  @override
  String get totalSpentStatLabel => 'Total Spent';

  @override
  String get logsCountSuffix => 'logs';

  @override
  String get editTooltip => 'Edit';

  @override
  String get tapToAddVehiclePhoto => 'Tap to add vehicle photo (Optional)';

  @override
  String get takePhoto => 'Take Photo';

  @override
  String get chooseFromGallery => 'Choose from Gallery';

  @override
  String get deleteVehicleConfirm =>
      'Delete this vehicle and all its maintenance logs permanently?';

  @override
  String get unitLabel => 'Unit';

  @override
  String get milesUnit => 'Miles (mi)';

  @override
  String get kmUnit => 'Km (km)';

  @override
  String get freePlanLimitMessage =>
      'Free plan includes up to 3 vehicles. Upgrade to GarageLog Pro to manage unlimited vehicles and support future updates.';

  @override
  String get appearanceSetting => 'Appearance';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get exportBackupTitle => 'Export Backup (JSON)';

  @override
  String get exportBackupSubtitle => 'Save local database to a JSON file';

  @override
  String get restoreBackupTitle => 'Restore Backup (JSON)';

  @override
  String get restoreBackupSubtitle => 'Import data from a GarageLog JSON file';

  @override
  String get termsDisclaimerTitle => 'Terms & Privacy Disclaimer';

  @override
  String get iUnderstandButton => 'I Understand';

  @override
  String get categoryLabel => 'Category';

  @override
  String get serviceTitleLabel => 'Service Title';

  @override
  String get odometerLabel => 'Odometer';

  @override
  String get noServiceLogsTitle => 'No Service Logs Yet';

  @override
  String get noServiceLogsSubtitle =>
      'Record oil changes, tire rotations, and repairs to keep a complete history.';

  @override
  String get deleteRecordConfirm =>
      'Delete this maintenance record permanently?';

  @override
  String get serviceRecordsSuffix => 'service records';

  @override
  String get noRemindersTitle => 'No Maintenance Reminders';

  @override
  String get noRemindersSubtitle =>
      'Schedule upcoming oil changes, inspections, or tire rotations so you never miss a service.';

  @override
  String get upcomingSection => 'UPCOMING';

  @override
  String get completedSection => 'COMPLETED';

  @override
  String get vehicleLabel => 'Vehicle';

  @override
  String get reminderTitleLabel => 'Reminder Title';

  @override
  String get dueDateLabel => 'Due Date';

  @override
  String get targetOdometerOptional => 'Target Odometer (Optional)';

  @override
  String get addVehicleFirstWarning =>
      'Please add a vehicle in My Garage first.';

  @override
  String get doneStatus => 'Done';

  @override
  String get dueTodayStatus => 'Due today';

  @override
  String get catOilChange => 'Oil & Filter Change';

  @override
  String get catTires => 'Tires & Alignment';

  @override
  String get catBrakes => 'Brake Pads & Rotors';

  @override
  String get catBattery => 'Battery & Electrical';

  @override
  String get catFluids => 'Coolant & Fluids';

  @override
  String get catFilters => 'Air & Cabin Filters';

  @override
  String get catEngine => 'Engine & Transmission';

  @override
  String get catInspection => 'State Inspection & Registration';

  @override
  String get catOther => 'Other Repair / Upgrade';
}
