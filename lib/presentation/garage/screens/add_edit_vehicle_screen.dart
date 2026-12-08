import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:garage_log/core/constants/app_constants.dart';
import 'package:garage_log/core/utils/validators.dart';
import 'package:garage_log/core/widgets/primary_button.dart';
import 'package:garage_log/data/models/vehicle_model.dart';
import 'package:garage_log/l10n/app_localizations.dart';
import 'package:garage_log/presentation/garage/cubit/garage_cubit.dart';
import 'package:garage_log/presentation/garage/screens/widgets/vehicle_image_picker_box.dart';

class AddEditVehicleScreen extends StatefulWidget {
  final VehicleModel? vehicle;

  const AddEditVehicleScreen({super.key, this.vehicle});

  @override
  State<AddEditVehicleScreen> createState() => _AddEditVehicleScreenState();
}

class _AddEditVehicleScreenState extends State<AddEditVehicleScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _yearController;
  late final TextEditingController _plateController;
  late final TextEditingController _odometerController;
  late String _distanceUnit;
  String? _imagePath;
  bool _isSaving = false;

  bool get _isEditing => widget.vehicle != null;

  @override
  void initState() {
    super.initState();
    final v = widget.vehicle;
    _nameController = TextEditingController(text: v?.name ?? '');
    _yearController = TextEditingController(
      text: v?.year.toString() ?? DateTime.now().year.toString(),
    );
    _plateController = TextEditingController(text: v?.licensePlate ?? '');
    _odometerController = TextEditingController(
      text: v != null ? v.currentOdometer.toString() : '0',
    );
    _distanceUnit = v?.distanceUnit ?? AppConstants.defaultDistanceUnit;
    _imagePath = v?.imagePath;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _yearController.dispose();
    _plateController.dispose();
    _odometerController.dispose();
    super.dispose();
  }

  Future<void> _handlePickImage(ImageSource source) async {
    final savedPath = await context.read<GarageCubit>().pickVehicleImage(
      source,
    );
    if (savedPath != null && mounted) {
      setState(() => _imagePath = savedPath);
    }
  }

  Future<void> _handleSave() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);

    await context.read<GarageCubit>().saveVehicle(
      existingId: widget.vehicle?.id,
      name: _nameController.text,
      year: int.parse(_yearController.text.trim()),
      licensePlate: _plateController.text,
      currentOdometer: int.parse(
        _odometerController.text.replaceAll(',', '').trim(),
      ),
      distanceUnit: _distanceUnit,
      imagePath: _imagePath,
      oldImagePath: widget.vehicle?.imagePath,
      existingCreatedAt: widget.vehicle?.createdAt,
    );

    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  Future<void> _handleDelete() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteButton),
        content: Text(l10n.deleteVehicleConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancelButton),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.deleteButton),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      await context.read<GarageCubit>().deleteVehicle(widget.vehicle!);
      if (mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? l10n.editVehicle : l10n.addVehicle),
        actions: [
          if (_isEditing)
            IconButton(
              onPressed: _handleDelete,
              icon: const Icon(Icons.delete_outline),
              tooltip: l10n.deleteButton,
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            VehicleImagePickerBox(
              imagePath: _imagePath,
              onPickImage: _handlePickImage,
              onRemoveImage: () => setState(() => _imagePath = null),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: l10n.vehicleName,
                hintText: 'e.g. Honda Civic, Ford F-150',
              ),
              textCapitalization: TextCapitalization.words,
              validator: (v) =>
                  Validators.requiredText(v, fieldName: l10n.vehicleName),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _yearController,
              decoration: InputDecoration(labelText: l10n.vehicleYear),
              keyboardType: TextInputType.number,
              validator: Validators.validYear,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _plateController,
              decoration: InputDecoration(labelText: l10n.licensePlate),
              textCapitalization: TextCapitalization.characters,
            ),
            const SizedBox(height: 14),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: TextFormField(
                    controller: _odometerController,
                    decoration: InputDecoration(
                      labelText: l10n.currentOdometer,
                    ),
                    keyboardType: TextInputType.number,
                    validator: (v) => Validators.nonNegativeInt(
                      v,
                      fieldName: l10n.currentOdometer,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _distanceUnit,
                    decoration: InputDecoration(labelText: l10n.unitLabel),
                    items: [
                      DropdownMenuItem(
                        value: 'mi',
                        child: Text(l10n.milesUnitLabel),
                      ),
                      DropdownMenuItem(
                        value: 'km',
                        child: Text(l10n.kmUnitLabel),
                      ),
                    ],
                    onChanged: (val) {
                      if (val != null) setState(() => _distanceUnit = val);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            PrimaryButton(
              label: l10n.saveButton,
              icon: Icons.check,
              isLoading: _isSaving,
              onPressed: _handleSave,
            ),
          ],
        ),
      ),
    );
  }
}
