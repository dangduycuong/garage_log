// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'GarageLog';

  @override
  String get garageTitle => 'Mi Garaje';

  @override
  String get addVehicle => 'Agregar vehículo';

  @override
  String get editVehicle => 'Editar vehículo';

  @override
  String get vehicleName => 'Nombre / Modelo del vehículo';

  @override
  String get vehicleYear => 'Año';

  @override
  String get licensePlate => 'Matrícula (Opcional)';

  @override
  String get currentOdometer => 'Kilometraje actual';

  @override
  String get serviceHistory => 'Historial de servicio';

  @override
  String get addServiceRecord => 'Agregar servicio';

  @override
  String get serviceDate => 'Fecha de servicio';

  @override
  String get serviceCost => 'Costo total';

  @override
  String get serviceNotes => 'Notas y piezas reemplazadas';

  @override
  String get attachReceipt => 'Adjuntar foto del recibo';

  @override
  String get remindersTitle => 'Recordatorios';

  @override
  String get addReminder => 'Agregar recordatorio';

  @override
  String get settingsTitle => 'Configuración';

  @override
  String get languageSetting => 'Idioma';

  @override
  String get exportPdfReport => 'Exportar informe PDF';

  @override
  String get backupData => 'Copia de seguridad y restaurar';

  @override
  String get upgradePro => 'Actualizar a Pro';

  @override
  String get saveButton => 'Guardar';

  @override
  String get cancelButton => 'Cancelar';

  @override
  String get deleteButton => 'Eliminar';

  @override
  String get noVehiclesTitle => 'Sin vehículos aún';

  @override
  String get noVehiclesSubtitle =>
      'Agrega tu primer vehículo para comenzar a registrar el mantenimiento y los gastos.';
}
