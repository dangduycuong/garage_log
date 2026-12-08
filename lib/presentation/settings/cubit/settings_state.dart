import 'package:equatable/equatable.dart';
import 'package:material_ui/material_ui.dart';

class SettingsState extends Equatable {
  final Locale locale;
  final ThemeMode themeMode;
  final bool isPro;
  final bool isLoading;
  final String? message;

  const SettingsState({
    this.locale = const Locale('en'),
    this.themeMode = ThemeMode.system,
    this.isPro = false,
    this.isLoading = false,
    this.message,
  });

  SettingsState copyWith({
    Locale? locale,
    ThemeMode? themeMode,
    bool? isPro,
    bool? isLoading,
    String? message,
    bool clearMessage = false,
  }) {
    return SettingsState(
      locale: locale ?? this.locale,
      themeMode: themeMode ?? this.themeMode,
      isPro: isPro ?? this.isPro,
      isLoading: isLoading ?? this.isLoading,
      message: clearMessage ? null : (message ?? this.message),
    );
  }

  @override
  List<Object?> get props => [locale, themeMode, isPro, isLoading, message];
}
