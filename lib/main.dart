import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_log/app.dart';
import 'package:garage_log/data/database/app_database.dart';
import 'package:garage_log/presentation/garage/cubit/garage_cubit.dart';
import 'package:garage_log/presentation/reminders/cubit/reminder_cubit.dart';
import 'package:garage_log/presentation/settings/cubit/settings_cubit.dart';
import 'package:garage_log/services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await AppDatabase.instance.database;
  await NotificationService.instance.initialize();

  final settingsCubit = SettingsCubit();
  await settingsCubit.loadSettings();

  final garageCubit = GarageCubit();
  await garageCubit.loadVehicles();

  final reminderCubit = ReminderCubit();
  await reminderCubit.loadReminders();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<SettingsCubit>.value(value: settingsCubit),
        BlocProvider<GarageCubit>.value(value: garageCubit),
        BlocProvider<ReminderCubit>.value(value: reminderCubit),
      ],
      child: const GarageLogApp(),
    ),
  );
}
