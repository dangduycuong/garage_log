// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'GarageLog';

  @override
  String get garageTitle => 'Mon Garage';

  @override
  String get addVehicle => 'Ajouter un véhicule';

  @override
  String get editVehicle => 'Modifier le véhicule';

  @override
  String get vehicleName => 'Nom / Modèle du véhicule';

  @override
  String get vehicleYear => 'Année';

  @override
  String get licensePlate => 'Plaque d\'immatriculation (Optionnel)';

  @override
  String get currentOdometer => 'Kilométrage actuel';

  @override
  String get serviceHistory => 'Historique d\'entretien';

  @override
  String get addServiceRecord => 'Ajouter un entretien';

  @override
  String get serviceDate => 'Date d\'entretien';

  @override
  String get serviceCost => 'Coût total';

  @override
  String get serviceNotes => 'Notes et pièces remplacées';

  @override
  String get attachReceipt => 'Joindre une photo du reçu';

  @override
  String get remindersTitle => 'Rappels';

  @override
  String get addReminder => 'Ajouter un rappel';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get languageSetting => 'Langue';

  @override
  String get exportPdfReport => 'Exporter le rapport PDF';

  @override
  String get backupData => 'Sauvegarder et restaurer';

  @override
  String get upgradePro => 'Passer à la version Pro';

  @override
  String get saveButton => 'Enregistrer';

  @override
  String get cancelButton => 'Annuler';

  @override
  String get deleteButton => 'Supprimer';

  @override
  String get noVehiclesTitle => 'Aucun véhicule';

  @override
  String get noVehiclesSubtitle =>
      'Ajoutez votre premier véhicule pour suivre l\'entretien et les dépenses.';
}
