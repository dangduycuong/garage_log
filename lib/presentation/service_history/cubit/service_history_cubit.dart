import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';
import 'package:garage_log/core/constants/app_constants.dart';
import 'package:garage_log/data/models/service_record_model.dart';
import 'package:garage_log/data/models/vehicle_model.dart';
import 'package:garage_log/data/repositories/service_record_repository.dart';
import 'package:garage_log/data/repositories/vehicle_repository.dart';
import 'package:garage_log/presentation/service_history/cubit/service_history_state.dart';
import 'package:garage_log/services/image_storage_service.dart';
import 'package:garage_log/services/pdf_export_service.dart';

class ServiceHistoryCubit extends Cubit<ServiceHistoryState> {
  final ServiceRecordRepository _recordRepo;
  final VehicleRepository _vehicleRepo;
  final ImageStorageService _imageService;
  final PdfExportService _pdfService;
  final Uuid _uuid;

  ServiceHistoryCubit({
    required VehicleModel vehicle,
    ServiceRecordRepository? recordRepo,
    VehicleRepository? vehicleRepo,
    ImageStorageService? imageService,
    PdfExportService? pdfService,
    Uuid? uuid,
  }) : _recordRepo = recordRepo ?? ServiceRecordRepository(),
       _vehicleRepo = vehicleRepo ?? VehicleRepository(),
       _imageService = imageService ?? ImageStorageService(),
       _pdfService = pdfService ?? PdfExportService(),
       _uuid = uuid ?? const Uuid(),
       super(ServiceHistoryState(vehicle: vehicle));

  Future<void> loadHistory() async {
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final latestVehicle =
          await _vehicleRepo.getVehicleById(state.vehicle.id) ?? state.vehicle;
      final records = await _recordRepo.getRecordsByVehicle(state.vehicle.id);
      emit(
        state.copyWith(
          vehicle: latestVehicle,
          records: records,
          isLoading: false,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Failed to load history: ${e.toString()}',
        ),
      );
    }
  }

  Future<String?> pickReceiptImage(ImageSource source) async {
    return _imageService.pickAndSaveImage(
      source: source,
      folderName: AppConstants.receiptFolderName,
    );
  }

  Future<void> saveRecord({
    String? existingId,
    required String categoryId,
    required String title,
    required DateTime serviceDate,
    required int odometer,
    required double cost,
    String? notes,
    String? receiptPath,
    String? oldReceiptPath,
    DateTime? existingCreatedAt,
  }) async {
    if (oldReceiptPath != null && oldReceiptPath != receiptPath) {
      await _imageService.deleteImageIfExists(oldReceiptPath);
    }

    final record = ServiceRecordModel(
      id: existingId ?? _uuid.v4(),
      vehicleId: state.vehicle.id,
      categoryId: categoryId,
      title: title.trim(),
      serviceDate: serviceDate,
      odometer: odometer,
      cost: cost,
      notes: (notes != null && notes.trim().isNotEmpty) ? notes.trim() : null,
      receiptPath: receiptPath,
      createdAt: existingCreatedAt ?? DateTime.now(),
    );

    if (existingId == null) {
      await _recordRepo.insertRecord(record);
    } else {
      await _recordRepo.updateRecord(record);
    }

    if (odometer > state.vehicle.currentOdometer) {
      final updatedVehicle = state.vehicle.copyWith(
        currentOdometer: odometer,
        updatedAt: DateTime.now(),
      );
      await _vehicleRepo.updateVehicle(updatedVehicle);
    }

    await loadHistory();
  }

  Future<void> deleteRecord(ServiceRecordModel record) async {
    await _imageService.deleteImageIfExists(record.receiptPath);
    await _recordRepo.deleteRecord(record.id);
    await loadHistory();
  }

  Future<void> exportPdfReport({Rect? sharePositionOrigin}) async {
    emit(state.copyWith(isExporting: true, clearError: true));
    try {
      await _pdfService.exportAndShareVehicleReport(
        vehicle: state.vehicle,
        records: state.records,
        sharePositionOrigin: sharePositionOrigin,
      );
      emit(state.copyWith(isExporting: false));
    } catch (e) {
      emit(
        state.copyWith(
          isExporting: false,
          errorMessage: 'Failed to export PDF: ${e.toString()}',
        ),
      );
    }
  }
}
