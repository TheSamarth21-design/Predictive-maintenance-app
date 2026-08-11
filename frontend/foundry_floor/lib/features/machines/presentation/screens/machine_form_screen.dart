import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../data/models/machine_model.dart';
import '../view_models/machine_detail_view_model.dart';
import '../view_models/machine_form_view_model.dart';
import '../widgets/image_picker_widget.dart';

/// Form screen for creating or editing a machine.
///
/// If [machineId] is null → create mode. Otherwise → edit mode.
class MachineFormScreen extends ConsumerStatefulWidget {
  const MachineFormScreen({super.key, this.machineId});

  final String? machineId;

  @override
  ConsumerState<MachineFormScreen> createState() => _MachineFormScreenState();
}

class _MachineFormScreenState extends ConsumerState<MachineFormScreen> {
  final _formKey = GlobalKey<FormState>();
  bool get _isEdit => widget.machineId != null;

  // Controllers
  late final TextEditingController _nameCtrl;
  late final TextEditingController _machineIdCtrl;
  late final TextEditingController _manufacturerCtrl;
  late final TextEditingController _modelCtrl;
  late final TextEditingController _serialCtrl;
  late final TextEditingController _plantCtrl;
  late final TextEditingController _deptCtrl;
  late final TextEditingController _locationCtrl;
  late final TextEditingController _capacityCtrl;
  late final TextEditingController _opHoursCtrl;
  late final TextEditingController _maintFreqCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _notesCtrl;

  String _machineType = 'Induction Furnace';
  MachineStatus _status = MachineStatus.operational;
  DateTime? _installDate;
  DateTime? _lastMaintDate;
  DateTime? _nextMaintDate;
  String? _imageUrl;
  XFile? _pickedImage;
  bool _initialized = false;

  static const _machineTypes = [
    'Induction Furnace',
    'Sand Mixer',
    'Molding Machine',
    'CNC Machine',
    'Shot Blasting',
    'Ladle',
    'Die Casting Machine',
    'Heat Treatment Furnace',
    'Other',
  ];

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController();
    _machineIdCtrl = TextEditingController();
    _manufacturerCtrl = TextEditingController();
    _modelCtrl = TextEditingController();
    _serialCtrl = TextEditingController();
    _plantCtrl = TextEditingController();
    _deptCtrl = TextEditingController();
    _locationCtrl = TextEditingController();
    _capacityCtrl = TextEditingController();
    _opHoursCtrl = TextEditingController(text: '0');
    _maintFreqCtrl = TextEditingController();
    _descCtrl = TextEditingController();
    _notesCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _machineIdCtrl.dispose();
    _manufacturerCtrl.dispose();
    _modelCtrl.dispose();
    _serialCtrl.dispose();
    _plantCtrl.dispose();
    _deptCtrl.dispose();
    _locationCtrl.dispose();
    _capacityCtrl.dispose();
    _opHoursCtrl.dispose();
    _maintFreqCtrl.dispose();
    _descCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  /// Pre-fill form fields when editing an existing machine.
  void _initFromMachine(MachineModel m) {
    if (_initialized) return;
    _initialized = true;

    _nameCtrl.text = m.name;
    _machineIdCtrl.text = m.machineId;
    _machineType = m.machineType;
    _manufacturerCtrl.text = m.manufacturer ?? '';
    _modelCtrl.text = m.model ?? '';
    _serialCtrl.text = m.serialNumber ?? '';
    _plantCtrl.text = m.plant ?? '';
    _deptCtrl.text = m.department ?? '';
    _locationCtrl.text = m.location ?? '';
    _capacityCtrl.text = m.capacity ?? '';
    _opHoursCtrl.text = m.operatingHours.toString();
    _maintFreqCtrl.text = m.maintenanceFrequency ?? '';
    _descCtrl.text = m.description ?? '';
    _notesCtrl.text = m.notes ?? '';
    _status = m.currentStatus;
    _imageUrl = m.imageUrl;

    if (m.installationDate != null) {
      _installDate = DateTime.tryParse(m.installationDate!);
    }
    if (m.lastMaintenanceDate != null) {
      _lastMaintDate = DateTime.tryParse(m.lastMaintenanceDate!);
    }
    if (m.nextMaintenanceDate != null) {
      _nextMaintDate = DateTime.tryParse(m.nextMaintenanceDate!);
    }
  }

  Future<void> _pickDate(BuildContext context, DateTime? initial,
      ValueChanged<DateTime> onPicked) async {
    final date = await showDatePicker(
      context: context,
      initialDate: initial ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (date != null) {
      setState(() => onPicked(date));
    }
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'Select date';
    return DateFormat('dd MMM yyyy').format(date);
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final formVm = ref.read(machineFormProvider.notifier);

    // Upload image if picked
    String? uploadedUrl = _imageUrl;
    if (_pickedImage != null) {
      uploadedUrl = await formVm.uploadImage(_pickedImage!);
    }

    final data = <String, dynamic>{
      'name': _nameCtrl.text.trim(),
      'machine_id': _machineIdCtrl.text.trim(),
      'machine_type': _machineType,
      'manufacturer': _manufacturerCtrl.text.trim().isEmpty
          ? null
          : _manufacturerCtrl.text.trim(),
      'model':
          _modelCtrl.text.trim().isEmpty ? null : _modelCtrl.text.trim(),
      'serial_number':
          _serialCtrl.text.trim().isEmpty ? null : _serialCtrl.text.trim(),
      'installation_date': _installDate?.toIso8601String().split('T').first,
      'plant':
          _plantCtrl.text.trim().isEmpty ? null : _plantCtrl.text.trim(),
      'department':
          _deptCtrl.text.trim().isEmpty ? null : _deptCtrl.text.trim(),
      'location':
          _locationCtrl.text.trim().isEmpty ? null : _locationCtrl.text.trim(),
      'capacity':
          _capacityCtrl.text.trim().isEmpty ? null : _capacityCtrl.text.trim(),
      'operating_hours': int.tryParse(_opHoursCtrl.text) ?? 0,
      'maintenance_frequency': _maintFreqCtrl.text.trim().isEmpty
          ? null
          : _maintFreqCtrl.text.trim(),
      'last_maintenance_date':
          _lastMaintDate?.toIso8601String().split('T').first,
      'next_maintenance_date':
          _nextMaintDate?.toIso8601String().split('T').first,
      'current_status': _status.displayName,
      'description':
          _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim(),
      'notes':
          _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
      'image_url': uploadedUrl,
      'custom_specs': {},
    };

    bool success;
    if (_isEdit) {
      success = await formVm.updateMachine(widget.machineId!, data);
    } else {
      success = await formVm.createMachine(data);
    }

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_isEdit ? 'Machine updated!' : 'Machine created!'),
        ),
      );
      if (_isEdit) {
        ref.invalidate(machineDetailProvider(widget.machineId!));
        context.pop();
      } else {
        context.go('/machines');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final formState = ref.watch(machineFormProvider);
    final theme = Theme.of(context);

    // If editing, load existing data
    if (_isEdit) {
      final detailAsync = ref.watch(machineDetailProvider(widget.machineId!));
      return detailAsync.when(
        data: (machine) {
          _initFromMachine(machine);
          return _buildForm(context, theme, formState);
        },
        loading: () => const Scaffold(
          body: Center(
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: AppColors.accent,
            ),
          ),
        ),
        error: (e, _) => Scaffold(
          appBar: AppBar(title: const Text('Edit Machine')),
          body: Center(child: Text('Error: $e')),
        ),
      );
    }

    return _buildForm(context, theme, formState);
  }

  Widget _buildForm(
      BuildContext context, ThemeData theme, MachineFormState formState) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEdit ? 'Edit Machine' : 'Add Machine'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.canPop() ? context.pop() : context.go('/machines'),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppColors.divider),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
          children: [
            // ── Image ──────────────────────────────────────────────
            ImagePickerWidget(
              currentImageUrl: _imageUrl,
              pickedImage: _pickedImage,
              onImagePicked: (img) => setState(() => _pickedImage = img),
            ),
            const SizedBox(height: 28),

            // ── Identity section ──────────────────────────────────
            _sectionHeader(theme, 'Identity', Icons.badge_outlined),
            const SizedBox(height: 12),
            TextFormField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: 'Machine Name *'),
              validator: (v) => Validators.required(v, 'Machine name'),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _machineIdCtrl,
              decoration: const InputDecoration(
                  labelText: 'Machine ID *',
                  hintText: 'e.g. IF-001'),
              validator: (v) => Validators.required(v, 'Machine ID'),
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              value: _machineType,
              decoration: const InputDecoration(labelText: 'Machine Type *'),
              items: _machineTypes
                  .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                  .toList(),
              onChanged: (v) => setState(() => _machineType = v!),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _manufacturerCtrl,
              decoration: const InputDecoration(labelText: 'Manufacturer'),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _modelCtrl,
              decoration: const InputDecoration(labelText: 'Model'),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _serialCtrl,
              decoration: const InputDecoration(labelText: 'Serial Number'),
            ),

            const SizedBox(height: 28),

            // ── Location section ──────────────────────────────────
            _sectionHeader(theme, 'Location', Icons.location_on_outlined),
            const SizedBox(height: 12),
            TextFormField(
              controller: _plantCtrl,
              decoration: const InputDecoration(
                  labelText: 'Plant', hintText: 'e.g. Plant A'),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _deptCtrl,
              decoration: const InputDecoration(labelText: 'Department'),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _locationCtrl,
              decoration: const InputDecoration(
                  labelText: 'Location / Bay',
                  hintText: 'e.g. Bay 3, Building B'),
            ),

            const SizedBox(height: 28),

            // ── Operations section ────────────────────────────────
            _sectionHeader(theme, 'Operations', Icons.settings_outlined),
            const SizedBox(height: 12),
            _dateTile('Installation Date', _installDate,
                (d) => _installDate = d),
            const SizedBox(height: 14),
            TextFormField(
              controller: _capacityCtrl,
              decoration: const InputDecoration(
                  labelText: 'Capacity', hintText: 'e.g. 5 Ton'),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _opHoursCtrl,
              decoration: const InputDecoration(
                  labelText: 'Operating Hours', suffixText: 'hrs'),
              keyboardType: TextInputType.number,
              validator: (v) => Validators.positiveInteger(v, 'Operating hours'),
            ),

            const SizedBox(height: 28),

            // ── Maintenance section ───────────────────────────────
            _sectionHeader(theme, 'Maintenance', Icons.build_outlined),
            const SizedBox(height: 12),
            TextFormField(
              controller: _maintFreqCtrl,
              decoration: const InputDecoration(
                  labelText: 'Maintenance Frequency',
                  hintText: 'e.g. Every 90 days'),
            ),
            const SizedBox(height: 14),
            _dateTile('Last Maintenance', _lastMaintDate,
                (d) => _lastMaintDate = d),
            const SizedBox(height: 14),
            _dateTile('Next Maintenance', _nextMaintDate,
                (d) => _nextMaintDate = d),

            const SizedBox(height: 28),

            // ── Status section ────────────────────────────────────
            _sectionHeader(theme, 'Status', Icons.info_outline),
            const SizedBox(height: 12),
            DropdownButtonFormField<MachineStatus>(
              value: _status,
              decoration: const InputDecoration(labelText: 'Current Status *'),
              items: MachineStatus.values
                  .map((s) => DropdownMenuItem(
                      value: s, child: Text(s.displayName)))
                  .toList(),
              onChanged: (v) => setState(() => _status = v!),
            ),

            const SizedBox(height: 28),

            // ── Description & Notes ───────────────────────────────
            _sectionHeader(theme, 'Additional Info', Icons.notes_outlined),
            const SizedBox(height: 12),
            TextFormField(
              controller: _descCtrl,
              decoration: const InputDecoration(labelText: 'Description'),
              maxLines: 3,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _notesCtrl,
              decoration: const InputDecoration(labelText: 'Notes'),
              maxLines: 3,
            ),

            const SizedBox(height: 32),

            // ── Error message ─────────────────────────────────────
            if (formState.error != null)
              Container(
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: AppColors.errorLight,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppColors.error.withValues(alpha: 0.2),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.error_outline,
                        color: AppColors.error, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(formState.error!,
                          style: const TextStyle(
                            color: AppColors.error,
                            fontSize: 13,
                          )),
                    ),
                  ],
                ),
              ),

            // ── Submit button ─────────────────────────────────────
            SizedBox(
              height: 48,
              child: FilledButton(
                onPressed: formState.isSubmitting ? null : _submit,
                child: formState.isSubmitting
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white),
                      )
                    : Text(_isEdit ? 'Save Changes' : 'Create Machine'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Helpers ────────────────────────────────────────────────────────

  Widget _sectionHeader(ThemeData theme, String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.accent),
        const SizedBox(width: 8),
        Text(
          title,
          style: theme.textTheme.labelLarge?.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _dateTile(
      String label, DateTime? value, ValueChanged<DateTime> onPicked) {
    return InkWell(
      onTap: () => _pickDate(context, value, onPicked),
      borderRadius: BorderRadius.circular(8),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          suffixIcon: const Icon(Icons.calendar_today,
              size: 16, color: AppColors.textTertiary),
        ),
        child: Text(
          _formatDate(value),
          style: TextStyle(
            color: value != null
                ? AppColors.textPrimary
                : AppColors.textTertiary,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}
