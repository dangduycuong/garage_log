import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:garage_log/presentation/settings/cubit/settings_state.dart';
import 'package:garage_log/services/backup_service.dart';

class SettingsCubit extends Cubit<SettingsState> {
  static const String _keyLocale = 'app_locale_code';
  static const String _keyTheme = 'app_theme_mode';
  static const String _keyIsPro = 'app_is_pro';

  final BackupService _backupService;

  SettingsCubit({BackupService? backupService})
    : _backupService = backupService ?? BackupService(),
      super(const SettingsState());

  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final langCode = prefs.getString(_keyLocale) ?? 'en';
    final themeIndex = prefs.getInt(_keyTheme) ?? ThemeMode.system.index;
    final isPro = prefs.getBool(_keyIsPro) ?? false;

    emit(
      state.copyWith(
        locale: Locale(langCode),
        themeMode: ThemeMode.values[themeIndex],
        isPro: isPro,
      ),
    );
  }

  Future<void> changeLocale(String languageCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyLocale, languageCode);
    emit(state.copyWith(locale: Locale(languageCode)));
  }

  Future<void> changeThemeMode(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyTheme, mode.index);
    emit(state.copyWith(themeMode: mode));
  }

  Future<void> exportBackup({Rect? sharePositionOrigin}) async {
    emit(state.copyWith(isLoading: true, clearMessage: true));
    try {
      await _backupService.exportBackupJson(
        sharePositionOrigin: sharePositionOrigin,
      );
      emit(state.copyWith(isLoading: false));
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          message: 'Backup failed: ${e.toString()}',
        ),
      );
    }
  }

  Future<bool> importBackup() async {
    emit(state.copyWith(isLoading: true, clearMessage: true));
    try {
      final restored = await _backupService.pickAndImportBackupJson();
      emit(
        state.copyWith(
          isLoading: false,
          message: restored ? 'Data restored successfully!' : null,
        ),
      );
      return restored;
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          message: 'Restore failed: ${e.toString()}',
        ),
      );
      return false;
    }
  }

  Future<void> toggleProDebug(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsPro, value);
    emit(state.copyWith(isPro: value));
  }
}
