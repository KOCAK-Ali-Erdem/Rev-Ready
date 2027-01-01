import 'package:dto/dto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:revready_app/l10n/app_localizations.dart';
import 'package:revready_app/services/maintenance_service.dart';
import 'package:revready_app/styles/colors.dart';
import 'package:revready_app/styles/maintenance_labels.dart';
import 'package:revready_app/styles/sizes.dart';
import 'package:revready_app/styles/texts.dart';
import 'package:revready_app/validators/validators.dart';
import 'package:revready_app/widgets/app_card.dart';
import 'package:revready_app/widgets/app_screen.dart';
import 'package:revready_app/widgets/back_header.dart';
import 'package:revready_app/widgets/confirm_dialog.dart';
import 'package:revready_app/widgets/info_row.dart';
import 'package:revready_app/widgets/number_field.dart';
import 'package:revready_app/widgets/relief_button.dart';
import 'package:revready_app/widgets/type_grid.dart';

// Adds a maintenance, or edits the given one
class MaintenanceFormScreen extends StatefulWidget {
  const MaintenanceFormScreen({
    super.key,
    required this.userBike,
    required this.type,
    this.maintenance,
  });

  final UserBike userBike;
  final MaintenanceType type;
  final Maintenance? maintenance; // null for a new one

  @override
  State<MaintenanceFormScreen> createState() => _MaintenanceFormScreenState();
}

class _MaintenanceFormScreenState extends State<MaintenanceFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _mileageController = TextEditingController();
  final _costController = TextEditingController();
  final _descriptionController = TextEditingController();
  late MaintenanceType _type;
  late DateTime _date;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    final maintenance = widget.maintenance;
    _type = maintenance?.type ?? widget.type;
    _date = maintenance?.date ?? DateTime.now();
    _mileageController.text =
        '${maintenance?.mileageKm ?? widget.userBike.mileageKm}';
    _costController.text = '${maintenance?.costEur ?? ''}';
    _descriptionController.text = maintenance?.description ?? '';
  }

  @override
  void dispose() {
    _mileageController.dispose();
    _costController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(widget.userBike.year - 1),
      lastDate: DateTime.now(),
    );
    if (date == null || !mounted) return;
    setState(() => _date = date);
  }

  // Runs an action on Firestore, then closes the screen
  Future<void> _run(Future<void> Function() action) async {
    setState(() => _isLoading = true);
    try {
      await action();
      if (!mounted) return;
      Navigator.pop(context);
    } on Exception {
      if (!mounted) return;
      final texts = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(texts.saveError)));
      setState(() => _isLoading = false);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final service = MaintenanceService(widget.userBike.id);
    final description = _descriptionController.text.trim();
    final maintenance = Maintenance(
      id: widget.maintenance?.id ?? '',
      type: _type,
      date: _date,
      mileageKm: int.parse(_mileageController.text),
      costEur: int.tryParse(_costController.text),
      description: description.isEmpty ? null : description,
    );

    await _run(
      () => widget.maintenance == null
          ? service.add(maintenance)
          : service.update(maintenance),
    );
  }

  Future<void> _delete() async {
    final texts = AppLocalizations.of(context)!;
    final isConfirmed = await showDialog<bool>(
      context: context,
      builder: (context) => ConfirmDialog(
        title: texts.deleteMaintenanceQuestion,
        text: texts.deleteMaintenanceText,
        confirmLabel: texts.deleteLabel,
      ),
    );
    if (isConfirmed != true || !mounted) return;

    final service = MaintenanceService(widget.userBike.id);
    await _run(() => service.delete(widget.maintenance!));
  }

  @override
  Widget build(BuildContext context) {
    final texts = AppLocalizations.of(context)!;
    final isOther = _type == MaintenanceType.other;

    return AppScreen(
      child: Column(
        children: [
          BackHeader(
            action: widget.maintenance == null
                ? null
                : IconButton(
                    icon: const Icon(Icons.delete_outline, color: kText),
                    tooltip: texts.deleteLabel,
                    onPressed: _isLoading ? null : _delete,
                  ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: kPaddingL),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(texts.whatDone, style: kScreenTitle),
                    const SizedBox(height: kPaddingM),
                    TypeGrid(
                      selected: _type,
                      onSelected: (type) => setState(() => _type = type),
                    ),
                    const SizedBox(height: kPaddingM),
                    // Required only for "Other"
                    TextFormField(
                      controller: _descriptionController,
                      style: kCardTitle,
                      maxLength: kMaxDescriptionLength,
                      decoration: InputDecoration(
                        labelText: isOther
                            ? texts.otherDescriptionLabel
                            : texts.descriptionLabel,
                        counterText: '',
                      ),
                      validator: (value) =>
                          isOther ? validateDescription(value, texts) : null,
                    ),
                    const SizedBox(height: kPaddingM),
                    AppCard(
                      onTap: _pickDate,
                      padding: const EdgeInsets.symmetric(
                        horizontal: kPaddingM,
                      ),
                      child: InfoRow(
                        label: texts.dateLabel,
                        value: formatDate(_date, texts),
                      ),
                    ),
                    const SizedBox(height: kPaddingM),
                    NumberField(
                      controller: _mileageController,
                      label: texts.mileageLabel,
                      unit: 'km',
                      validator: (value) => validateMileage(
                        value,
                        widget.userBike.mileageKm,
                        texts,
                      ),
                    ),
                    const SizedBox(height: kPaddingM),
                    NumberField(
                      controller: _costController,
                      label: texts.costLabel,
                      unit: '€',
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(kPaddingL),
            child: ReliefButton(
              label: texts.saveButton,
              onPressed: _isLoading ? null : _submit,
            ),
          ),
        ],
      ),
    );
  }
}
