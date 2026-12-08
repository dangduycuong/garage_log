import 'package:material_ui/material_ui.dart';
import 'package:garage_log/core/utils/locale_helper.dart';
import 'package:garage_log/l10n/app_localizations.dart';

class LanguageSelectorDialog extends StatelessWidget {
  final String currentLanguageCode;
  final ValueChanged<String> onSelected;

  const LanguageSelectorDialog({
    super.key,
    required this.currentLanguageCode,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AlertDialog(
      title: Text(l10n.languageSetting),
      contentPadding: const EdgeInsets.symmetric(vertical: 12),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: LocaleHelper.supportedLocales.map((item) {
          final isSelected = item.code == currentLanguageCode;
          return ListTile(
            title: Text(item.nativeName),
            trailing: isSelected
                ? Icon(
                    Icons.check_circle,
                    color: Theme.of(context).colorScheme.primary,
                  )
                : null,
            onTap: () {
              onSelected(item.code);
              Navigator.of(context).pop();
            },
          );
        }).toList(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancelButton),
        ),
      ],
    );
  }
}
