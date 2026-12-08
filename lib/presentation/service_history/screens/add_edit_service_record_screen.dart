import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:garage_log/core/constants/maintenance_categories.dart';
import 'package:garage_log/core/utils/category_l10n_helper.dart';
import 'package:garage_log/core/utils/date_helper.dart';
import 'package:garage_log/core/utils/validators.dart';
import 'package:garage_log/core/widgets/primary_button.dart';
import 'package:garage_log/data/models/service_record_model.dart';
import 'package:garage_log/l10n/app_localizations.dart';
import 'package:garage_log/presentation/service_history/cubit/service_history_cubit.dart';
import 'package:garage_log/presentation/service_history/screens/widgets/receipt_image_picker.dart';

class AddEditServiceRecordScreen extends StatefulWidget {
  final ServiceRecordModel? record;

  const AddEditServiceRecordScreen({super.key, this.record});

  @override
  State<AddEditServiceRecordScreen> createState() =>
      _AddEditServiceRecordScreenState();
}

class _AddEditServiceRecordScreenState
    extends State<AddEditServiceRecordScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _categoryId;
  late final TextEditingController _titleController;
  late final TextEditingController _odometerController;
  late final TextEditingController _costController;
  late final TextEditingController _notesController;
  late DateTime _serviceDate;
  String? _receiptPath;
  bool _isSaving = false;
  bool _didInitLocalizedTitle = false;

  bool get _isEditing => widget.record != null;

  @override
  void initState() {
    super.initState();
    final r = widget.record;
    final vehicle = context.read<ServiceHistoryCubit>().state.vehicle;

    _categoryId = r?.categoryId ?? MaintenanceCategories.all.first.id;
    _titleController = TextEditingController(text: r?.title ?? '');
    _odometerController = TextEditingController(
      text: (r?.odometer ?? vehicle.currentOdometer).toString(),
    );
    _costController = TextEditingController(
      text: r != null ? r.cost.toStringAsFixed(2) : '',
    );
    _notesController = TextEditingController(text: r?.notes ?? '');
    _serviceDate = r?.serviceDate ?? DateTime.now();
    _receiptPath = r?.receiptPath;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_didInitLocalizedTitle && !_isEditing) {
      final l10n = AppLocalizations.of(context);
      _titleController.text = CategoryL10nHelper.getLabel(l10n, _categoryId);
      _didInitLocalizedTitle = true;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _odometerController.dispose();
    _costController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _serviceDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(const Duration(days: 1)),
    );
    if (picked != null && mounted) {
      setState(() => _serviceDate = picked);
    }
  }

  Future<void> _handlePickReceipt(ImageSource source) async {
    final savedPath = await context
        .read<ServiceHistoryCubit>()
        .pickReceiptImage(source);
    if (savedPath != null && mounted) {
      setState(() => _receiptPath = savedPath);
    }
  }

  Future<void> _handleSave() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);

    final costValue = _costController.text.trim().isEmpty
        ? 0.0
        : double.parse(_costController.text.replaceAll(',', '').trim());

    await context.read<ServiceHistoryCubit>().saveRecord(
      existingId: widget.record?.id,
      categoryId: _categoryId,
      title: _titleController.text,
      serviceDate: _serviceDate,
      odometer: int.parse(_odometerController.text.replaceAll(',', '').trim()),
      cost: costValue,
      notes: _notesController.text,
      receiptPath: _receiptPath,
      oldReceiptPath: widget.record?.receiptPath,
      existingCreatedAt: widget.record?.createdAt,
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
        content: Text(l10n.deleteRecordConfirm),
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
      await context.read<ServiceHistoryCubit>().deleteRecord(widget.record!);
      if (mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final vehicle = context.read<ServiceHistoryCubit>().state.vehicle;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.addServiceRecord),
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
            DropdownButtonFormField<String>(
              initialValue: _categoryId,
              isExpanded: true,
              decoration: InputDecoration(labelText: l10n.categoryLabel),
              items: MaintenanceCategories.all.map((cat) {
                return DropdownMenuItem(
                  value: cat.id,
                  child: Row(
                    children: [
                      Icon(cat.icon, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          CategoryL10nHelper.getLabel(l10n, cat.id),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (val) {
                if (val == null) return;
                setState(() {
                  _categoryId = val;
                  if (!_isEditing) {
                    _titleController.text = CategoryL10nHelper.getLabel(
                      l10n,
                      val,
                    );
                  }
                });
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _titleController,
              decoration: InputDecoration(labelText: l10n.serviceTitleLabel),
              validator: (v) =>
                  Validators.requiredText(v, fieldName: l10n.serviceTitleLabel),
            ),
            const SizedBox(height: 14),
            InkWell(
              onTap: _pickDate,
              child: InputDecorator(
                decoration: InputDecoration(
                  labelText: l10n.serviceDate,
                  suffixIcon: const Icon(Icons.calendar_today_outlined),
                ),
                child: Text(DateHelper.formatDisplay(_serviceDate)),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _odometerController,
                    decoration: InputDecoration(
                      labelText:
                          '${l10n.odometerLabel} (${vehicle.distanceUnit})',
                    ),
                    keyboardType: TextInputType.number,
                    validator: (v) => Validators.nonNegativeInt(
                      v,
                      fieldName: l10n.odometerLabel,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _costController,
                    decoration: InputDecoration(
                      labelText: '${l10n.serviceCost} (\$)',
                      hintText: '0.00',
                    ),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    validator: (v) => Validators.nonNegativeDouble(
                      v,
                      fieldName: l10n.serviceCost,
                      isRequired: false,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _notesController,
              decoration: InputDecoration(labelText: l10n.serviceNotes),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            ReceiptImagePicker(
              receiptPath: _receiptPath,
              onPickImage: _handlePickReceipt,
              onRemoveImage: () => setState(() => _receiptPath = null),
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
