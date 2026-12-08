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

  @override
  String get vehiclesStatLabel => 'Véhicules';

  @override
  String get servicesStatLabel => 'Entretiens';

  @override
  String get totalSpentStatLabel => 'Total dépensé';

  @override
  String logsCountLabel(int count) {
    return '$count entrées';
  }

  @override
  String get tapToAddVehiclePhoto =>
      'Appuyez pour ajouter une photo (Optionnel)';

  @override
  String get takePhoto => 'Prendre une photo';

  @override
  String get chooseFromGallery => 'Choisir dans la galerie';

  @override
  String get scanReceiptPhoto => 'Photographier le reçu';

  @override
  String get deleteVehicleConfirm =>
      'Supprimer définitivement ce véhicule et tout son historique ?';

  @override
  String get unitLabel => 'Unité';

  @override
  String get milesUnitLabel => 'Miles (mi)';

  @override
  String get kmUnitLabel => 'Km (km)';

  @override
  String get proLimitMessage =>
      'La version gratuite inclut 1 véhicule. Passez à GarageLog Pro pour gérer un nombre illimité de véhicules et exporter des rapports PDF.';

  @override
  String get categoryLabel => 'Catégorie';

  @override
  String get serviceTitleLabel => 'Titre de l\'entretien';

  @override
  String get odometerLabel => 'Kilométrage';

  @override
  String get deleteRecordConfirm => 'Supprimer définitivement cet entretien ?';

  @override
  String get noServiceLogsTitle => 'Aucun entretien enregistré';

  @override
  String get noServiceLogsSubtitle =>
      'Enregistrez vos vidanges, pneus et réparations pour conserver un historique complet.';

  @override
  String serviceRecordsCount(int count) {
    return '$count entretiens';
  }

  @override
  String get vehicleLabel => 'Véhicule';

  @override
  String get reminderTitleLabel => 'Titre du rappel';

  @override
  String get dueDateLabel => 'Date d\'échéance';

  @override
  String get targetOdometerOptional => 'Kilométrage cible (Optionnel)';

  @override
  String get addVehicleFirstWarning =>
      'Veuillez d\'abord ajouter un véhicule dans Mon Garage.';

  @override
  String get noRemindersTitle => 'Aucun rappel d\'entretien';

  @override
  String get noRemindersSubtitle =>
      'Planifiez vos prochaines vidanges ou révisions pour ne manquer aucun entretien.';

  @override
  String upcomingSection(int count) {
    return 'À VENIR ($count)';
  }

  @override
  String completedSection(int count) {
    return 'TERMINÉS ($count)';
  }

  @override
  String get statusDone => 'Terminé';

  @override
  String statusOverdue(int days) {
    return 'En retard de ${days}j';
  }

  @override
  String get statusDueToday => 'Aujourd\'hui';

  @override
  String statusInDays(int days) {
    return 'Dans ${days}j';
  }

  @override
  String get appearanceSetting => 'Apparence';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get backupSubtitle => 'Exporter la base de données en fichier JSON';

  @override
  String get legalTitle => 'Conditions et confidentialité';

  @override
  String get legalSection1Title => '1. Stockage hors ligne';

  @override
  String get legalSection1Body =>
      'Tous les journaux, reçus et rappels sont stockés localement sur votre appareil. GarageLog ne collecte ni ne transfère vos données personnelles vers des serveurs externes.';

  @override
  String get legalSection2Title => '2. Limitation de responsabilité';

  @override
  String get legalSection2Body =>
      'Cette application est fournie « en l\'état » à des fins de suivi personnel uniquement. Les utilisateurs sont seuls responsables de la vérification des échéances et de la sauvegarde régulière de leurs données.';

  @override
  String get iUnderstandButton => 'J\'ai compris';

  @override
  String get catOilChange => 'Vidange et filtre à huile';

  @override
  String get catTires => 'Pneus et parallélisme';

  @override
  String get catBrakes => 'Plaquettes et disques de frein';

  @override
  String get catBattery => 'Batterie et électricité';

  @override
  String get catFluids => 'Liquide de refroidissement et fluides';

  @override
  String get catFilters => 'Filtres à air et d\'habitacle';

  @override
  String get catEngine => 'Moteur et transmission';

  @override
  String get catInspection => 'Contrôle technique';

  @override
  String get catOther => 'Autre réparation / amélioration';
}
