import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:garage_log/core/constants/maintenance_categories.dart';
import 'package:garage_log/core/utils/currency_formatter.dart';
import 'package:garage_log/core/utils/date_helper.dart';
import 'package:garage_log/data/models/service_record_model.dart';
import 'package:garage_log/data/models/vehicle_model.dart';

class PdfReportBuilder {
  PdfReportBuilder._();

  static pw.Document buildVehicleHistoryDocument({
    required VehicleModel vehicle,
    required List<ServiceRecordModel> records,
  }) {
    final pdf = pw.Document();
    final double totalCost = records.fold(0.0, (sum, item) => sum + item.cost);

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (context) => [
          _buildHeader(vehicle, totalCost, records.length),
          pw.SizedBox(height: 20),
          _buildRecordsTable(vehicle, records),
          pw.SizedBox(height: 24),
          _buildFooter(),
        ],
      ),
    );

    return pdf;
  }

  static pw.Widget _buildHeader(
    VehicleModel vehicle,
    double totalCost,
    int recordCount,
  ) {
    final plateText =
        (vehicle.licensePlate != null &&
            vehicle.licensePlate!.trim().isNotEmpty)
        ? ' • Plate: ${vehicle.licensePlate}'
        : '';

    return pw.Container(
      padding: const pw.EdgeInsets.all(16),
      decoration: pw.BoxDecoration(
        color: PdfColors.grey100,
        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
        border: pw.Border.all(color: PdfColors.grey300),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            'VEHICLE MAINTENANCE & SERVICE REPORT',
            style: pw.TextStyle(
              fontSize: 11,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.blue900,
            ),
          ),
          pw.SizedBox(height: 6),
          pw.Text(
            '${vehicle.year} ${vehicle.name}',
            style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            'Current Odometer: ${CurrencyFormatter.formatDistance(vehicle.currentOdometer, unit: vehicle.distanceUnit)}$plateText',
            style: const pw.TextStyle(fontSize: 11, color: PdfColors.grey700),
          ),
          pw.Divider(height: 20, color: PdfColors.grey300),
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(
                'Total Service Records: $recordCount',
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              ),
              pw.Text(
                'Total Maintenance Cost: ${CurrencyFormatter.format(totalCost)}',
                style: pw.TextStyle(
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.blue900,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildRecordsTable(
    VehicleModel vehicle,
    List<ServiceRecordModel> records,
  ) {
    if (records.isEmpty) {
      return pw.Center(
        child: pw.Padding(
          padding: const pw.EdgeInsets.all(24),
          child: pw.Text('No maintenance records logged for this vehicle.'),
        ),
      );
    }

    final headers = ['Date', 'Category', 'Service / Notes', 'Odometer', 'Cost'];
    final rows = records.map((record) {
      final category = MaintenanceCategories.findById(record.categoryId);
      final description = (record.notes != null && record.notes!.isNotEmpty)
          ? '${record.title}\n(${record.notes})'
          : record.title;

      return [
        DateHelper.formatShort(record.serviceDate),
        category.label,
        description,
        CurrencyFormatter.formatDistance(
          record.odometer,
          unit: vehicle.distanceUnit,
        ),
        CurrencyFormatter.format(record.cost),
      ];
    }).toList();

    return pw.TableHelper.fromTextArray(
      headers: headers,
      data: rows,
      headerStyle: pw.TextStyle(
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.white,
        fontSize: 10,
      ),
      headerDecoration: const pw.BoxDecoration(color: PdfColors.blue900),
      cellStyle: const pw.TextStyle(fontSize: 9.5),
      cellPadding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      oddRowDecoration: const pw.BoxDecoration(color: PdfColors.grey50),
      columnWidths: {
        0: const pw.FlexColumnWidth(1.3),
        1: const pw.FlexColumnWidth(1.8),
        2: const pw.FlexColumnWidth(2.8),
        3: const pw.FlexColumnWidth(1.4),
        4: const pw.FlexColumnWidth(1.2),
      },
    );
  }

  static pw.Widget _buildFooter() {
    final generatedDate = DateHelper.formatDisplay(DateTime.now());
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Divider(color: PdfColors.grey300),
        pw.Text(
          'Generated by GarageLog on $generatedDate. Records entered by vehicle owner.',
          style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey600),
        ),
      ],
    );
  }
}
