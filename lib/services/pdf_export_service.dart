import 'dart:io';
import 'dart:ui';

import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:garage_log/data/models/service_record_model.dart';
import 'package:garage_log/data/models/vehicle_model.dart';
import 'package:garage_log/services/pdf_report_builder.dart';

class PdfExportService {
  Future<void> exportAndShareVehicleReport({
    required VehicleModel vehicle,
    required List<ServiceRecordModel> records,
    Rect? sharePositionOrigin,
  }) async {
    final pdfDocument = PdfReportBuilder.buildVehicleHistoryDocument(
      vehicle: vehicle,
      records: records,
    );

    final bytes = await pdfDocument.save();
    final Directory tempDir = await getTemporaryDirectory();

    final String safeVehicleName = vehicle.name
        .replaceAll(RegExp(r'[^a-zA-Z0-9]+'), '_')
        .toLowerCase();
    final String dateStamp = DateTime.now().toIso8601String().split('T').first;
    final String fileName =
        '${vehicle.year}_${safeVehicleName}_service_report_$dateStamp.pdf';
    final String filePath = path.join(tempDir.path, fileName);

    final File pdfFile = File(filePath);
    await pdfFile.writeAsBytes(bytes);

    await Share.shareXFiles(
      [XFile(filePath)],
      subject: '${vehicle.year} ${vehicle.name} - Maintenance History Report',
      sharePositionOrigin: sharePositionOrigin,
    );
  }
}
