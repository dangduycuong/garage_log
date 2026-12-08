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
  String logsCountLabel(int count) {
    return '$count logs';
  }

  @override
  String get tapToAddVehiclePhoto => 'Tap to add vehicle photo (Optional)';

  @override
  String get takePhoto => 'Take Photo';

  @override
  String get chooseFromGallery => 'Choose from Gallery';

  @override
  String get scanReceiptPhoto => 'Scan / Take Receipt Photo';

  @override
  String get deleteVehicleConfirm =>
      'Delete this vehicle and all its maintenance logs permanently?';

  @override
  String get unitLabel => 'Unit';

  @override
  String get milesUnitLabel => 'Miles (mi)';

  @override
  String get kmUnitLabel => 'Km (km)';

  @override
  String get proLimitMessage =>
      'Free plan includes 1 vehicle. Upgrade to GarageLog Pro to manage unlimited vehicles and export PDF reports.';

  @override
  String get categoryLabel => 'Category';

  @override
  String get serviceTitleLabel => 'Service Title';

  @override
  String get odometerLabel => 'Odometer';

  @override
  String get deleteRecordConfirm =>
      'Delete this maintenance record permanently?';

  @override
  String get noServiceLogsTitle => 'No Service Logs Yet';

  @override
  String get noServiceLogsSubtitle =>
      'Record oil changes, tire rotations, and repairs to keep a complete history.';

  @override
  String serviceRecordsCount(int count) {
    return '$count service records';
  }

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
  String get noRemindersTitle => 'No Maintenance Reminders';

  @override
  String get noRemindersSubtitle =>
      'Schedule upcoming oil changes, inspections, or tire rotations so you never miss a service.';

  @override
  String upcomingSection(int count) {
    return 'UPCOMING ($count)';
  }

  @override
  String completedSection(int count) {
    return 'COMPLETED ($count)';
  }

  @override
  String get statusDone => 'Done';

  @override
  String statusOverdue(int days) {
    return '${days}d overdue';
  }

  @override
  String get statusDueToday => 'Due today';

  @override
  String statusInDays(int days) {
    return 'In ${days}d';
  }

  @override
  String get appearanceSetting => 'Appearance';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get backupSubtitle => 'Export local database to JSON file';

  @override
  String get legalTitle => 'Terms & Privacy Disclaimer';

  @override
  String get legalSection1Title => '1. Offline-First Data Storage';

  @override
  String get legalSection1Body =>
      'All vehicle logs, receipts, and reminders are stored locally on your device. GarageLog does not collect or upload your personal data to external servers.';

  @override
  String get legalSection2Title => '2. Limitation of Liability';

  @override
  String get legalSection2Body =>
      'This application is provided \"AS-IS\" for personal record-keeping only. Users are solely responsible for verifying maintenance schedules, numbers, and backing up their data regularly.';

  @override
  String get iUnderstandButton => 'I Understand';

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
