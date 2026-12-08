import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';
import 'package:garage_log/core/constants/app_constants.dart';
import 'package:garage_log/data/models/vehicle_model.dart';
import 'package:garage_log/data/repositories/vehicle_repository.dart';
import 'package:garage_log/presentation/garage/cubit/garage_state.dart';
import 'package:garage_log/services/image_storage_service.dart';

class GarageCubit extends Cubit<GarageState> {
  final VehicleRepository _vehicleRepo;
  final ImageStorageService _imageService;
  final Uuid _uuid;

  GarageCubit({
    VehicleRepository? vehicleRepo,
    ImageStorageService? imageService,
    Uuid? uuid,
  }) : _vehicleRepo = vehicleRepo ?? VehicleRepository(),
       _imageService = imageService ?? ImageStorageService(),
       _uuid = uuid ?? const Uuid(),
       super(const GarageState());

  Future<void> loadVehicles() async {
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final summaries = await _vehicleRepo.getAllVehicleSummaries();
      emit(state.copyWith(vehicles: summaries, isLoading: false));
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Failed to load vehicles: ${e.toString()}',
        ),
      );
    }
  }

  Future<String?> pickVehicleImage(ImageSource source) async {
    return _imageService.pickAndSaveImage(
      source: source,
      folderName: AppConstants.vehicleImageFolderName,
    );
  }

  Future<void> saveVehicle({
    String? existingId,
    required String name,
    required int year,
    String? licensePlate,
    required int currentOdometer,
    required String distanceUnit,
    String? imagePath,
    String? oldImagePath,
    DateTime? existingCreatedAt,
  }) async {
    final now = DateTime.now();

    if (oldImagePath != null && oldImagePath != imagePath) {
      await _imageService.deleteImageIfExists(oldImagePath);
    }

    final vehicle = VehicleModel(
      id: existingId ?? _uuid.v4(),
      name: name.trim(),
      year: year,
      licensePlate: (licensePlate != null && licensePlate.trim().isNotEmpty)
          ? licensePlate.trim()
          : null,
      currentOdometer: currentOdometer,
      distanceUnit: distanceUnit,
      imagePath: imagePath,
      createdAt: existingCreatedAt ?? now,
      updatedAt: now,
    );

    if (existingId == null) {
      await _vehicleRepo.insertVehicle(vehicle);
    } else {
      await _vehicleRepo.updateVehicle(vehicle);
    }

    await loadVehicles();
  }

  Future<void> deleteVehicle(VehicleModel vehicle) async {
    await _imageService.deleteImageIfExists(vehicle.imagePath);
    await _vehicleRepo.deleteVehicle(vehicle.id);
    await loadVehicles();
  }
}
