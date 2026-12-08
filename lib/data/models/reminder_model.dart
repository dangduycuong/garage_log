import 'package:equatable/equatable.dart';
import 'package:garage_log/data/database/tables/reminders_table.dart';

class ReminderModel extends Equatable {
  final String id;
  final String vehicleId;
  final String categoryId;
  final String title;
  final DateTime dueDate;
  final int? dueOdometer;
  final int notificationId;
  final bool isCompleted;
  final DateTime createdAt;

  const ReminderModel({
    required this.id,
    required this.vehicleId,
    required this.categoryId,
    required this.title,
    required this.dueDate,
    this.dueOdometer,
    required this.notificationId,
    required this.isCompleted,
    required this.createdAt,
  });

  factory ReminderModel.fromMap(Map<String, dynamic> map) {
    return ReminderModel(
      id: map[RemindersTable.colId] as String,
      vehicleId: map[RemindersTable.colVehicleId] as String,
      categoryId: map[RemindersTable.colCategoryId] as String,
      title: map[RemindersTable.colTitle] as String,
      dueDate: DateTime.parse(map[RemindersTable.colDueDate] as String),
      dueOdometer: map[RemindersTable.colDueOdometer] as int?,
      notificationId: map[RemindersTable.colNotificationId] as int,
      isCompleted: (map[RemindersTable.colIsCompleted] as int? ?? 0) == 1,
      createdAt: DateTime.parse(map[RemindersTable.colCreatedAt] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      RemindersTable.colId: id,
      RemindersTable.colVehicleId: vehicleId,
      RemindersTable.colCategoryId: categoryId,
      RemindersTable.colTitle: title,
      RemindersTable.colDueDate: dueDate.toIso8601String(),
      RemindersTable.colDueOdometer: dueOdometer,
      RemindersTable.colNotificationId: notificationId,
      RemindersTable.colIsCompleted: isCompleted ? 1 : 0,
      RemindersTable.colCreatedAt: createdAt.toIso8601String(),
    };
  }

  ReminderModel copyWith({
    String? id,
    String? vehicleId,
    String? categoryId,
    String? title,
    DateTime? dueDate,
    int? dueOdometer,
    int? notificationId,
    bool? isCompleted,
    DateTime? createdAt,
  }) {
    return ReminderModel(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      categoryId: categoryId ?? this.categoryId,
      title: title ?? this.title,
      dueDate: dueDate ?? this.dueDate,
      dueOdometer: dueOdometer ?? this.dueOdometer,
      notificationId: notificationId ?? this.notificationId,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    vehicleId,
    categoryId,
    title,
    dueDate,
    dueOdometer,
    notificationId,
    isCompleted,
    createdAt,
  ];
}
