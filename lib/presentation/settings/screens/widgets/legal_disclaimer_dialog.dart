import 'package:material_ui/material_ui.dart';

class LegalDisclaimerDialog extends StatelessWidget {
  const LegalDisclaimerDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Terms & Privacy Disclaimer'),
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
          child: const Text('I Understand'),
        ),
      ],
    );
  }
}
