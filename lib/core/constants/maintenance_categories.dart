import 'package:material_ui/material_ui.dart';

class MaintenanceCategoryItem {
  final String id;
  final String label;
  final IconData icon;

  const MaintenanceCategoryItem({
    required this.id,
    required this.label,
    required this.icon,
  });
}

class MaintenanceCategories {
  MaintenanceCategories._();

  static const List<MaintenanceCategoryItem> all = [
    MaintenanceCategoryItem(
      id: 'oil_change',
      label: 'Oil & Filter Change',
      icon: Icons.oil_barrel_outlined,
    ),
    MaintenanceCategoryItem(
      id: 'tires',
      label: 'Tires & Alignment',
      icon: Icons.tire_repair_outlined,
    ),
    MaintenanceCategoryItem(
      id: 'brakes',
      label: 'Brake Pads & Rotors',
      icon: Icons.disc_full_outlined,
    ),
    MaintenanceCategoryItem(
      id: 'battery',
      label: 'Battery & Electrical',
      icon: Icons.battery_charging_full_outlined,
    ),
    MaintenanceCategoryItem(
      id: 'fluids',
      label: 'Coolant & Fluids',
      icon: Icons.water_drop_outlined,
    ),
    MaintenanceCategoryItem(
      id: 'filters',
      label: 'Air & Cabin Filters',
      icon: Icons.air_outlined,
    ),
    MaintenanceCategoryItem(
      id: 'engine',
      label: 'Engine & Transmission',
      icon: Icons.settings_outlined,
    ),
    MaintenanceCategoryItem(
      id: 'inspection',
      label: 'State Inspection & Registration',
      icon: Icons.verified_outlined,
    ),
    MaintenanceCategoryItem(
      id: 'other',
      label: 'Other Repair / Upgrade',
      icon: Icons.build_outlined,
    ),
  ];

  static MaintenanceCategoryItem findById(String id) {
    return all.firstWhere((item) => item.id == id, orElse: () => all.last);
  }
}
