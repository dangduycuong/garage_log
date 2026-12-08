import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_log/core/utils/share_origin_helper.dart';
import 'package:garage_log/presentation/garage/cubit/garage_cubit.dart';
import 'package:garage_log/presentation/reminders/cubit/reminder_cubit.dart';
import 'package:garage_log/presentation/settings/cubit/settings_cubit.dart';
import 'package:garage_log/presentation/settings/screens/widgets/legal_disclaimer_dialog.dart';

class BackupSectionCard extends StatelessWidget {
  final bool isLoading;

  const BackupSectionCard({super.key, required this.isLoading});

  Future<void> _handleRestore(BuildContext context) async {
    final settingsCubit = context.read<SettingsCubit>();
    final garageCubit = context.read<GarageCubit>();
    final reminderCubit = context.read<ReminderCubit>();

    final restored = await settingsCubit.importBackup();
    if (restored) {
      await garageCubit.loadVehicles();
      await reminderCubit.loadReminders();
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SettingsCubit>();

    return Card(
      child: Column(
        children: [
          Builder(
            builder: (tileContext) => ListTile(
              leading: const Icon(Icons.upload_file_outlined),
              title: const Text('Export Backup (JSON)'),
              subtitle: const Text('Save local database to a JSON file'),
              trailing: isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.share_outlined),
              onTap: isLoading
                  ? null
                  : () => cubit.exportBackup(
                      sharePositionOrigin:
                          ShareOriginHelper.getOriginFromContext(tileContext),
                    ),
            ),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.restore_outlined),
            title: const Text('Restore Backup (JSON)'),
            subtitle: const Text('Import data from a GarageLog JSON file'),
            trailing: const Icon(Icons.folder_open_outlined),
            onTap: isLoading ? null : () => _handleRestore(context),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.gavel_outlined),
            title: const Text('Terms & Privacy Disclaimer'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => showDialog<void>(
              context: context,
              builder: (_) => const LegalDisclaimerDialog(),
            ),
          ),
        ],
      ),
    );
  }
}
