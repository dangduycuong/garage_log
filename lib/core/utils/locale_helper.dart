import 'package:material_ui/material_ui.dart';

class SupportedLocaleItem {
  final Locale locale;
  final String nativeName;
  final String code;

  const SupportedLocaleItem({
    required this.locale,
    required this.nativeName,
    required this.code,
  });
}

class LocaleHelper {
  LocaleHelper._();

  static const List<SupportedLocaleItem> supportedLocales = [
    SupportedLocaleItem(
      locale: Locale('en'),
      nativeName: 'English',
      code: 'en',
    ),
    SupportedLocaleItem(
      locale: Locale('vi'),
      nativeName: 'Tiếng Việt',
      code: 'vi',
    ),
    SupportedLocaleItem(
      locale: Locale('fr'),
      nativeName: 'Français',
      code: 'fr',
    ),
    SupportedLocaleItem(
      locale: Locale('es'),
      nativeName: 'Español',
      code: 'es',
    ),
  ];

  static String getNativeName(String languageCode) {
    return supportedLocales
        .firstWhere(
          (item) => item.code == languageCode,
          orElse: () => supportedLocales.first,
        )
        .nativeName;
  }
}
