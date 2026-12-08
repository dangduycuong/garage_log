import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_log/core/utils/locale_helper.dart';
import 'package:garage_log/core/utils/share_origin_helper.dart';
import 'package:garage_log/l10n/app_localizations.dart';
import 'package:garage_log/presentation/settings/cubit/settings_cubit.dart';
import 'package:garage_log/presentation/settings/cubit/settings_state.dart';
import 'package:garage_log/presentation/settings/screens/widgets/language_selector_dialog.dart';
import 'package:garage_log/presentation/settings/screens/widgets/legal_disclaimer_dialog.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: BlocConsumer<SettingsCubit, SettingsState>(
        listener: (context, state) {
          if (state.message != null) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.message!)));
          }
        },
        builder: (context, state) {
          final cubit = context.read<SettingsCubit>();
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.language),
                      title: Text(l10n.languageSetting),
                      subtitle: Text(
                        LocaleHelper.getNativeName(state.locale.languageCode),
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => showDialog<void>(
                        context: context,
                        builder: (_) => LanguageSelectorDialog(
                          currentLanguageCode: state.locale.languageCode,
                          onSelected: cubit.changeLocale,
                        ),
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.brightness_6_outlined),
                      title: const Text('Appearance'),
                      trailing: DropdownButton<ThemeMode>(
                        value: state.themeMode,
                        underline: const SizedBox.shrink(),
                        items: const [
                          DropdownMenuItem(
                            value: ThemeMode.system,
                            child: Text('System'),
                          ),
                          DropdownMenuItem(
                            value: ThemeMode.light,
                            child: Text('Light'),
                          ),
                          DropdownMenuItem(
                            value: ThemeMode.dark,
                            child: Text('Dark'),
                          ),
                        ],
                        onChanged: (mode) {
                          if (mode != null) cubit.changeThemeMode(mode);
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Column(
                  children: [
                    Builder(
                      builder: (tileContext) => ListTile(
                        leading: const Icon(Icons.backup_outlined),
                        title: Text(l10n.backupData),
                        subtitle: const Text(
                          'Export local database to JSON file',
                        ),
                        trailing: state.isLoading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.share_outlined),
                        onTap: state.isLoading
                            ? null
                            : () => cubit.exportBackup(
                                sharePositionOrigin:
                                    ShareOriginHelper.getOriginFromContext(
                                      tileContext,
                                    ),
                              ),
                      ),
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
              ),
            ],
          );
        },
      ),
    );
  }
}
