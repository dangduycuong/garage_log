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

  @override
  String get vehiclesStatLabel => 'Vehículos';

  @override
  String get servicesStatLabel => 'Servicios';

  @override
  String get totalSpentStatLabel => 'Gasto total';

  @override
  String get logsCountSuffix => 'registros';

  @override
  String get editTooltip => 'Editar';

  @override
  String get tapToAddVehiclePhoto =>
      'Toca para agregar foto del vehículo (Opcional)';

  @override
  String get takePhoto => 'Tomar foto';

  @override
  String get chooseFromGallery => 'Elegir de la galería';

  @override
  String get deleteVehicleConfirm =>
      '¿Eliminar permanentemente este vehículo y todo su historial?';

  @override
  String get unitLabel => 'Unidad';

  @override
  String get milesUnit => 'Millas (mi)';

  @override
  String get kmUnit => 'Km (km)';

  @override
  String get freePlanLimitMessage =>
      'El plan gratuito incluye hasta 3 vehículos. Actualiza a GarageLog Pro para gestionar vehículos ilimitados.';

  @override
  String get appearanceSetting => 'Apariencia';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get exportBackupTitle => 'Exportar copia (JSON)';

  @override
  String get exportBackupSubtitle => 'Guardar base de datos en un archivo JSON';

  @override
  String get restoreBackupTitle => 'Restaurar copia (JSON)';

  @override
  String get restoreBackupSubtitle =>
      'Importar datos desde un archivo de GarageLog';

  @override
  String get termsDisclaimerTitle => 'Términos y exención de responsabilidad';

  @override
  String get iUnderstandButton => 'Entendido';

  @override
  String get categoryLabel => 'Categoría';

  @override
  String get serviceTitleLabel => 'Título del servicio';

  @override
  String get odometerLabel => 'Kilometraje';

  @override
  String get noServiceLogsTitle => 'Sin registros de servicio';

  @override
  String get noServiceLogsSubtitle =>
      'Registra cambios de aceite, neumáticos y reparaciones para mantener un historial completo.';

  @override
  String get deleteRecordConfirm => '¿Eliminar permanentemente este registro?';

  @override
  String get serviceRecordsSuffix => 'registros';

  @override
  String get noRemindersTitle => 'Sin recordatorios';

  @override
  String get noRemindersSubtitle =>
      'Programa próximos cambios de aceite o revisiones para no olvidar ningún servicio.';

  @override
  String get upcomingSection => 'PRÓXIMOS';

  @override
  String get completedSection => 'COMPLETADOS';

  @override
  String get vehicleLabel => 'Vehículo';

  @override
  String get reminderTitleLabel => 'Título del recordatorio';

  @override
  String get dueDateLabel => 'Fecha de vencimiento';

  @override
  String get targetOdometerOptional => 'Kilometraje objetivo (Opcional)';

  @override
  String get addVehicleFirstWarning =>
      'Por favor agrega primero un vehículo en Mi Garaje.';

  @override
  String get doneStatus => 'Hecho';

  @override
  String get dueTodayStatus => 'Vence hoy';

  @override
  String get catOilChange => 'Cambio de aceite y filtro';

  @override
  String get catTires => 'Neumáticos y alineación';

  @override
  String get catBrakes => 'Pastillas y discos de freno';

  @override
  String get catBattery => 'Batería y sistema eléctrico';

  @override
  String get catFluids => 'Refrigerante y fluidos';

  @override
  String get catFilters => 'Filtros de aire y cabina';

  @override
  String get catEngine => 'Motor y transmisión';

  @override
  String get catInspection => 'Inspección técnica y registro';

  @override
  String get catOther => 'Otra reparación / Mejora';
}
