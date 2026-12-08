import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_log/l10n/app_localizations.dart';
import 'package:garage_log/presentation/garage/screens/garage_screen.dart';
import 'package:garage_log/presentation/reminders/cubit/reminder_cubit.dart';
import 'package:garage_log/presentation/reminders/screens/reminders_screen.dart';
import 'package:garage_log/presentation/settings/screens/settings_screen.dart';

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    const List<Widget> pages = [
      GarageScreen(),
      RemindersScreen(),
      SettingsScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() => _currentIndex = index);
          if (index == 1) {
            context.read<ReminderCubit>().loadReminders();
          }
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.garage_outlined),
            selectedIcon: const Icon(Icons.garage),
            label: l10n.garageTitle,
          ),
          NavigationDestination(
            icon: const Icon(Icons.notifications_outlined),
            selectedIcon: const Icon(Icons.notifications),
            label: l10n.remindersTitle,
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings),
            label: l10n.settingsTitle,
          ),
        ],
      ),
    );
  }
}
