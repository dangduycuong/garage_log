import 'package:material_ui/material_ui.dart';
import 'package:garage_log/core/constants/maintenance_categories.dart';
import 'package:garage_log/core/utils/category_l10n_helper.dart';
import 'package:garage_log/core/utils/date_helper.dart';
import 'package:garage_log/core/utils/validators.dart';
import 'package:garage_log/data/models/vehicle_model.dart';
import 'package:garage_log/l10n/app_localizations.dart';

class AddReminderDialog extends StatefulWidget {
  final List<VehicleModel> vehicles;
  final Future<void> Function({
    required String vehicleId,
    required String categoryId,
    required String title,
    required DateTime dueDate,
    int? dueOdometer,
  })
  onSave;

  const AddReminderDialog({
    super.key,
    required this.vehicles,
    required this.onSave,
  });

  @override
  State<AddReminderDialog> createState() => _AddReminderDialogState();
}

class _AddReminderDialogState extends State<AddReminderDialog> {
  final _formKey = GlobalKey<FormState>();
  late String _selectedVehicleId;
  late String _selectedCategoryId;
  late final TextEditingController _titleController;
  late final TextEditingController _odometerController;
  late DateTime _dueDate;
  bool _isSaving = false;
  bool _didInitLocalizedTitle = false;

  @override
  void initState() {
    super.initState();
    _selectedVehicleId = widget.vehicles.first.id;
    _selectedCategoryId = MaintenanceCategories.all.first.id;
    _titleController = TextEditingController();
    _odometerController = TextEditingController();
    _dueDate = DateHelper.addMonths(DateTime.now(), 6);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_didInitLocalizedTitle) {
      final l10n = AppLocalizations.of(context);
      _titleController.text = CategoryL10nHelper.getLabel(
        l10n,
        _selectedCategoryId,
      );
      _didInitLocalizedTitle = true;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _odometerController.dispose();
    super.dispose();
  }

  Future<void> _pickDueDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 3650)),
    );
    if (picked != null && mounted) {
      setState(() => _dueDate = picked);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);

    final odoText = _odometerController.text.replaceAll(',', '').trim();
    final int? dueOdo = odoText.isEmpty ? null : int.tryParse(odoText);

    await widget.onSave(
      vehicleId: _selectedVehicleId,
      categoryId: _selectedCategoryId,
      title: _titleController.text,
      dueDate: _dueDate,
      dueOdometer: dueOdo,
    );

    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AlertDialog(
      title: Text(l10n.addReminder),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: _selectedVehicleId,
                isExpanded: true,
                decoration: InputDecoration(labelText: l10n.vehicleLabel),
                items: widget.vehicles.map((v) {
                  return DropdownMenuItem(
                    value: v.id,
                    child: Text(
                      '${v.year} ${v.name}',
                      overflow: TextOverflow.ellipsis,
                    ),
                  );
                }).toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _selectedVehicleId = val);
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _selectedCategoryId,
                isExpanded: true,
                decoration: InputDecoration(labelText: l10n.categoryLabel),
                items: MaintenanceCategories.all.map((cat) {
                  return DropdownMenuItem(
                    value: cat.id,
                    child: Text(
                      CategoryL10nHelper.getLabel(l10n, cat.id),
                      overflow: TextOverflow.ellipsis,
                    ),
                  );
                }).toList(),
                onChanged: (val) {
                  if (val == null) return;
                  setState(() {
                    _selectedCategoryId = val;
                    _titleController.text = CategoryL10nHelper.getLabel(
                      l10n,
                      val,
                    );
                  });
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(labelText: l10n.reminderTitleLabel),
                validator: (v) => Validators.requiredText(
                  v,
                  fieldName: l10n.reminderTitleLabel,
                ),
              ),
              const SizedBox(height: 12),
              InkWell(
                onTap: _pickDueDate,
                child: InputDecorator(
                  decoration: InputDecoration(
                    labelText: l10n.dueDateLabel,
                    suffixIcon: const Icon(Icons.event_outlined),
                  ),
                  child: Text(DateHelper.formatDisplay(_dueDate)),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _odometerController,
                decoration: InputDecoration(
                  labelText: l10n.targetOdometerOptional,
                ),
                keyboardType: TextInputType.number,
                validator: (v) => Validators.nonNegativeInt(
                  v,
                  fieldName: l10n.targetOdometerOptional,
                  isRequired: false,
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isSaving ? null : () => Navigator.of(context).pop(),
          child: Text(l10n.cancelButton),
        ),
        FilledButton(
          onPressed: _isSaving ? null : _submit,
          child: Text(l10n.saveButton),
        ),
      ],
    );
  }
}
