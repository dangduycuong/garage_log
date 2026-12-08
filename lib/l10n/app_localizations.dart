import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('vi'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'GarageLog'**
  String get appTitle;

  /// No description provided for @garageTitle.
  ///
  /// In en, this message translates to:
  /// **'My Garage'**
  String get garageTitle;

  /// No description provided for @addVehicle.
  ///
  /// In en, this message translates to:
  /// **'Add Vehicle'**
  String get addVehicle;

  /// No description provided for @editVehicle.
  ///
  /// In en, this message translates to:
  /// **'Edit Vehicle'**
  String get editVehicle;

  /// No description provided for @vehicleName.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Name / Model'**
  String get vehicleName;

  /// No description provided for @vehicleYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get vehicleYear;

  /// No description provided for @licensePlate.
  ///
  /// In en, this message translates to:
  /// **'License Plate (Optional)'**
  String get licensePlate;

  /// No description provided for @currentOdometer.
  ///
  /// In en, this message translates to:
  /// **'Current Odometer'**
  String get currentOdometer;

  /// No description provided for @serviceHistory.
  ///
  /// In en, this message translates to:
  /// **'Service History'**
  String get serviceHistory;

  /// No description provided for @addServiceRecord.
  ///
  /// In en, this message translates to:
  /// **'Add Service Record'**
  String get addServiceRecord;

  /// No description provided for @serviceDate.
  ///
  /// In en, this message translates to:
  /// **'Service Date'**
  String get serviceDate;

  /// No description provided for @serviceCost.
  ///
  /// In en, this message translates to:
  /// **'Total Cost'**
  String get serviceCost;

  /// No description provided for @serviceNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes & Parts Replaced'**
  String get serviceNotes;

  /// No description provided for @attachReceipt.
  ///
  /// In en, this message translates to:
  /// **'Attach Receipt Photo'**
  String get attachReceipt;

  /// No description provided for @remindersTitle.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get remindersTitle;

  /// No description provided for @addReminder.
  ///
  /// In en, this message translates to:
  /// **'Add Reminder'**
  String get addReminder;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @languageSetting.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSetting;

  /// No description provided for @exportPdfReport.
  ///
  /// In en, this message translates to:
  /// **'Export PDF Report'**
  String get exportPdfReport;

  /// No description provided for @backupData.
  ///
  /// In en, this message translates to:
  /// **'Backup & Restore Data'**
  String get backupData;

  /// No description provided for @upgradePro.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Pro'**
  String get upgradePro;

  /// No description provided for @saveButton.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveButton;

  /// No description provided for @cancelButton.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelButton;

  /// No description provided for @deleteButton.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteButton;

  /// No description provided for @noVehiclesTitle.
  ///
  /// In en, this message translates to:
  /// **'No Vehicles Yet'**
  String get noVehiclesTitle;

  /// No description provided for @noVehiclesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add your first vehicle to start tracking maintenance and expenses.'**
  String get noVehiclesSubtitle;

  /// No description provided for @vehiclesStatLabel.
  ///
  /// In en, this message translates to:
  /// **'Vehicles'**
  String get vehiclesStatLabel;

  /// No description provided for @servicesStatLabel.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get servicesStatLabel;

  /// No description provided for @totalSpentStatLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Spent'**
  String get totalSpentStatLabel;

  /// No description provided for @logsCountSuffix.
  ///
  /// In en, this message translates to:
  /// **'logs'**
  String get logsCountSuffix;

  /// No description provided for @editTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editTooltip;

  /// No description provided for @tapToAddVehiclePhoto.
  ///
  /// In en, this message translates to:
  /// **'Tap to add vehicle photo (Optional)'**
  String get tapToAddVehiclePhoto;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take Photo'**
  String get takePhoto;

  /// No description provided for @chooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery'**
  String get chooseFromGallery;

  /// No description provided for @deleteVehicleConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this vehicle and all its maintenance logs permanently?'**
  String get deleteVehicleConfirm;

  /// No description provided for @unitLabel.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get unitLabel;

  /// No description provided for @milesUnit.
  ///
  /// In en, this message translates to:
  /// **'Miles (mi)'**
  String get milesUnit;

  /// No description provided for @kmUnit.
  ///
  /// In en, this message translates to:
  /// **'Km (km)'**
  String get kmUnit;

  /// No description provided for @freePlanLimitMessage.
  ///
  /// In en, this message translates to:
  /// **'Free plan includes up to 3 vehicles. Upgrade to GarageLog Pro to manage unlimited vehicles and support future updates.'**
  String get freePlanLimitMessage;

  /// No description provided for @appearanceSetting.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearanceSetting;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @exportBackupTitle.
  ///
  /// In en, this message translates to:
  /// **'Export Backup (JSON)'**
  String get exportBackupTitle;

  /// No description provided for @exportBackupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save local database to a JSON file'**
  String get exportBackupSubtitle;

  /// No description provided for @restoreBackupTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore Backup (JSON)'**
  String get restoreBackupTitle;

  /// No description provided for @restoreBackupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Import data from a GarageLog JSON file'**
  String get restoreBackupSubtitle;

  /// No description provided for @termsDisclaimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Terms & Privacy Disclaimer'**
  String get termsDisclaimerTitle;

  /// No description provided for @iUnderstandButton.
  ///
  /// In en, this message translates to:
  /// **'I Understand'**
  String get iUnderstandButton;

  /// No description provided for @categoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get categoryLabel;

  /// No description provided for @serviceTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Service Title'**
  String get serviceTitleLabel;

  /// No description provided for @odometerLabel.
  ///
  /// In en, this message translates to:
  /// **'Odometer'**
  String get odometerLabel;

  /// No description provided for @noServiceLogsTitle.
  ///
  /// In en, this message translates to:
  /// **'No Service Logs Yet'**
  String get noServiceLogsTitle;

  /// No description provided for @noServiceLogsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Record oil changes, tire rotations, and repairs to keep a complete history.'**
  String get noServiceLogsSubtitle;

  /// No description provided for @deleteRecordConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this maintenance record permanently?'**
  String get deleteRecordConfirm;

  /// No description provided for @serviceRecordsSuffix.
  ///
  /// In en, this message translates to:
  /// **'service records'**
  String get serviceRecordsSuffix;

  /// No description provided for @noRemindersTitle.
  ///
  /// In en, this message translates to:
  /// **'No Maintenance Reminders'**
  String get noRemindersTitle;

  /// No description provided for @noRemindersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Schedule upcoming oil changes, inspections, or tire rotations so you never miss a service.'**
  String get noRemindersSubtitle;

  /// No description provided for @upcomingSection.
  ///
  /// In en, this message translates to:
  /// **'UPCOMING'**
  String get upcomingSection;

  /// No description provided for @completedSection.
  ///
  /// In en, this message translates to:
  /// **'COMPLETED'**
  String get completedSection;

  /// No description provided for @vehicleLabel.
  ///
  /// In en, this message translates to:
  /// **'Vehicle'**
  String get vehicleLabel;

  /// No description provided for @reminderTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Reminder Title'**
  String get reminderTitleLabel;

  /// No description provided for @dueDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Due Date'**
  String get dueDateLabel;

  /// No description provided for @targetOdometerOptional.
  ///
  /// In en, this message translates to:
  /// **'Target Odometer (Optional)'**
  String get targetOdometerOptional;

  /// No description provided for @addVehicleFirstWarning.
  ///
  /// In en, this message translates to:
  /// **'Please add a vehicle in My Garage first.'**
  String get addVehicleFirstWarning;

  /// No description provided for @doneStatus.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get doneStatus;

  /// No description provided for @dueTodayStatus.
  ///
  /// In en, this message translates to:
  /// **'Due today'**
  String get dueTodayStatus;

  /// No description provided for @catOilChange.
  ///
  /// In en, this message translates to:
  /// **'Oil & Filter Change'**
  String get catOilChange;

  /// No description provided for @catTires.
  ///
  /// In en, this message translates to:
  /// **'Tires & Alignment'**
  String get catTires;

  /// No description provided for @catBrakes.
  ///
  /// In en, this message translates to:
  /// **'Brake Pads & Rotors'**
  String get catBrakes;

  /// No description provided for @catBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery & Electrical'**
  String get catBattery;

  /// No description provided for @catFluids.
  ///
  /// In en, this message translates to:
  /// **'Coolant & Fluids'**
  String get catFluids;

  /// No description provided for @catFilters.
  ///
  /// In en, this message translates to:
  /// **'Air & Cabin Filters'**
  String get catFilters;

  /// No description provided for @catEngine.
  ///
  /// In en, this message translates to:
  /// **'Engine & Transmission'**
  String get catEngine;

  /// No description provided for @catInspection.
  ///
  /// In en, this message translates to:
  /// **'State Inspection & Registration'**
  String get catInspection;

  /// No description provided for @catOther.
  ///
  /// In en, this message translates to:
  /// **'Other Repair / Upgrade'**
  String get catOther;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'fr', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
