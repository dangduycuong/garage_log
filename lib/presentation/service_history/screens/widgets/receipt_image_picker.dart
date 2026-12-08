import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';
import 'package:garage_log/l10n/app_localizations.dart';

class ReceiptImagePicker extends StatelessWidget {
  final String? receiptPath;
  final Future<void> Function(ImageSource source) onPickImage;
  final VoidCallback onRemoveImage;

  const ReceiptImagePicker({
    super.key,
    required this.receiptPath,
    required this.onPickImage,
    required this.onRemoveImage,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final hasReceipt =
        receiptPath != null &&
        receiptPath!.isNotEmpty &&
        File(receiptPath!).existsSync();

    if (hasReceipt) {
      return Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.file(
              File(receiptPath!),
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: IconButton.filledTonal(
              onPressed: onRemoveImage,
              icon: const Icon(Icons.delete_outline, size: 20),
            ),
          ),
        ],
      );
    }

    return OutlinedButton.icon(
      onPressed: () => _showSourceSheet(context),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      icon: const Icon(Icons.receipt_long_outlined),
      label: Text(l10n.attachReceipt),
    );
  }

  void _showSourceSheet(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined),
              title: Text(l10n.takePhoto),
              onTap: () {
                Navigator.of(ctx).pop();
                onPickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(l10n.chooseFromGallery),
              onTap: () {
                Navigator.of(ctx).pop();
                onPickImage(ImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );
  }
}
