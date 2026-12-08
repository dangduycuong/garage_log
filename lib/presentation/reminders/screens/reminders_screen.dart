import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_log/core/widgets/empty_state_widget.dart';
import 'package:garage_log/l10n/app_localizations.dart';
import 'package:garage_log/presentation/garage/cubit/garage_cubit.dart';
import 'package:garage_log/presentation/reminders/cubit/reminder_cubit.dart';
import 'package:garage_log/presentation/reminders/cubit/reminder_state.dart';
import 'package:garage_log/presentation/reminders/screens/widgets/add_reminder_dialog.dart';
import 'package:garage_log/presentation/reminders/screens/widgets/reminder_item_card.dart';

class RemindersScreen extends StatelessWidget {
  const RemindersScreen({super.key});

  Future<void> _openAddDialog(BuildContext context) async {
    final reminderCubit = context.read<ReminderCubit>();
    await reminderCubit.loadReminders();
    if (!context.mounted) return;

    final vehicles = reminderCubit.state.vehicleMap.values.toList();
    if (vehicles.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please add a vehicle in My Garage first.'),
        ),
      );
      return;
    }

    await showDialog<void>(
      context: context,
      builder: (_) => AddReminderDialog(
        vehicles: vehicles,
        onSave: reminderCubit.createReminder,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.remindersTitle),
        actions: [
          IconButton(
            onPressed: () => _openAddDialog(context),
            icon: const Icon(Icons.add_alarm_outlined),
            tooltip: l10n.addReminder,
          ),
        ],
      ),
      body: BlocBuilder<ReminderCubit, ReminderState>(
        builder: (context, state) {
          final cubit = context.read<ReminderCubit>();

          if (state.isLoading && state.reminders.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.reminders.isEmpty) {
            return EmptyStateWidget(
              icon: Icons.notifications_none_outlined,
              title: 'No Maintenance Reminders',
              subtitle: 'Schedule upcoming oil changes, inspections, or tire rotations so you never miss a service.',
              actionLabel: l10n.addReminder,
              onAction: () => _openAddDialog(context),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              await context.read<GarageCubit>().loadVehicles();
              await cubit.loadReminders();
            },
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (state.activeReminders.isNotEmpty) ...[
                  Text(
                    'UPCOMING (${state.activeReminders.length})',
                    style: Theme.of(context).textTheme.labelMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  ...state.activeReminders.map(
                    (rem) => ReminderItemCard(
                      reminder: rem,
                      vehicle: state.vehicleMap[rem.vehicleId],
                      onToggleComplete: () => cubit.toggleCompleted(rem),
                      onDelete: () => cubit.deleteReminder(rem),
                    ),
                  ),
                ],
                if (state.completedReminders.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Text(
                    'COMPLETED (${state.completedReminders.length})',
                    style: Theme.of(context).textTheme.labelMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  ...state.completedReminders.map(
                    (rem) => ReminderItemCard(
                      reminder: rem,
                      vehicle: state.vehicleMap[rem.vehicleId],
                      onToggleComplete: () => cubit.toggleCompleted(rem),
                      onDelete: () => cubit.deleteReminder(rem),
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openAddDialog(context),
        icon: const Icon(Icons.add_alarm),
        label: Text(l10n.addReminder),
      ),
    );
  }
}
