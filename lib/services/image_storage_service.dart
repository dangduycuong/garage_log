import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

class ImageStorageService {
  final ImagePicker _picker;
  final Uuid _uuid;

  ImageStorageService({ImagePicker? picker, Uuid? uuid})
    : _picker = picker ?? ImagePicker(),
      _uuid = uuid ?? const Uuid();

  Future<String?> pickAndSaveImage({
    required ImageSource source,
    required String folderName,
  }) async {
    final XFile? pickedFile = await _picker.pickImage(
      source: source,
      maxWidth: 1600,
      maxHeight: 1600,
      imageQuality: 85,
    );

    if (pickedFile == null) return null;

    final Directory appDir = await getApplicationDocumentsDirectory();
    final Directory targetDir = Directory(path.join(appDir.path, folderName));

    if (!await targetDir.exists()) {
      await targetDir.create(recursive: true);
    }

    final String extension = path.extension(pickedFile.path).isNotEmpty
        ? path.extension(pickedFile.path)
        : '.jpg';
    final String fileName = '${_uuid.v4()}$extension';
    final String savedPath = path.join(targetDir.path, fileName);

    final File savedFile = await File(pickedFile.path).copy(savedPath);
    return savedFile.path;
  }

  Future<void> deleteImageIfExists(String? filePath) async {
    if (filePath == null || filePath.isEmpty) return;
    final File file = File(filePath);
    if (await file.exists()) {
      await file.delete();
    }
  }
}
