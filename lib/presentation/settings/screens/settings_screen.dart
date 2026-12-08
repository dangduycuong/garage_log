import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_log/core/utils/locale_helper.dart';
import 'package:garage_log/l10n/app_localizations.dart';
import 'package:garage_log/presentation/settings/cubit/settings_cubit.dart';
import 'package:garage_log/presentation/settings/cubit/settings_state.dart';
import 'package:garage_log/presentation/settings/screens/widgets/backup_section_card.dart';
import 'package:garage_log/presentation/settings/screens/widgets/language_selector_dialog.dart';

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
                      title: Text(l10n.appearanceSetting),
                      trailing: DropdownButton<ThemeMode>(
                        value: state.themeMode,
                        underline: const SizedBox.shrink(),
                        items: [
                          DropdownMenuItem(
                            value: ThemeMode.system,
                            child: Text(l10n.themeSystem),
                          ),
                          DropdownMenuItem(
                            value: ThemeMode.light,
                            child: Text(l10n.themeLight),
                          ),
                          DropdownMenuItem(
                            value: ThemeMode.dark,
                            child: Text(l10n.themeDark),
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
              BackupSectionCard(isLoading: state.isLoading),
            ],
          );
        },
      ),
    );
  }
}
