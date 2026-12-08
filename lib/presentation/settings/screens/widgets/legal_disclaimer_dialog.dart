import 'package:material_ui/material_ui.dart';
import 'package:garage_log/l10n/app_localizations.dart';

class LegalDisclaimerDialog extends StatelessWidget {
  const LegalDisclaimerDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AlertDialog(
      title: Text(l10n.termsDisclaimerTitle),
      content: const SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '1. Offline-First Data Storage',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 4),
            Text(
              'All vehicle logs, receipts, and reminders are stored locally on your device. GarageLog does not collect or upload your personal data to external servers.',
            ),
            SizedBox(height: 12),
            Text(
              '2. Limitation of Liability',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 4),
            Text(
              'This application is provided "AS-IS" for personal record-keeping only. Users are solely responsible for verifying maintenance schedules, numbers, and backing up their data regularly.',
            ),
          ],
        ),
      ),
      actions: [
        FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.iUnderstandButton),
        ),
      ],
    );
  }
}
