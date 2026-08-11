// lib/features/diagnostic_admin/diagnostic_admin_screens.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/generic_crud/column_spec.dart';
import '../../core/generic_crud/crud_form_screen.dart';
import '../../core/generic_crud/crud_list_screen.dart';
import '../../core/rbac/permission.dart';
import '../../core/rbac/permission_guard.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/app_dropdown.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/form_section.dart';
import '../../app/theme.dart';
import 'diagnostic_admin_vm.dart';
import 'models/lab_center.dart';

class LabCentersListScreen extends ConsumerWidget {
  const LabCentersListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canCreate = ref.watch(rbacServiceProvider).can(Permission.diagAdminCreate);

    return CrudListScreen<LabCenter>(
        provider: labCentersListProvider,
        title: 'Lab Centers',
        rowKey: (center) => center.id,
        searchable: true,
        columns: const [
          ColumnSpec('Name', _centerName),
          ColumnSpec('Type', _centerType),
          ColumnSpec('Location', _location),
          ColumnSpec('Status', _operationalStatus),
          ColumnSpec('Director', _labDirector),
        ],
        onRowTap: (center) => context.push('/diagnostic/lab-centers/${center.id}'),
        onCreate: canCreate ? () => context.push('/diagnostic/lab-centers/new') : null,

    );
  }

  static String _centerName(LabCenter c) => c.centerName;
  static String _centerType(LabCenter c) => c.centerType;
  static String _location(LabCenter c) => c.location;
  static String _operationalStatus(LabCenter c) => c.operationalStatus;
  static String _labDirector(LabCenter c) => c.labDirector;
}

class LabCenterFormScreen extends ConsumerStatefulWidget {
  final String id;
  const LabCenterFormScreen({super.key, required this.id});

  @override
  ConsumerState<LabCenterFormScreen> createState() => _LabCenterFormScreenState();
}

class _LabCenterFormScreenState extends ConsumerState<LabCenterFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _typeCtrl;
  late final TextEditingController _locationCtrl;
  late final TextEditingController _directorCtrl;
  late final TextEditingController _machinesActiveCtrl;
  late final TextEditingController _machinesTotalCtrl;
  late final TextEditingController _capacityCtrl;
  late final TextEditingController _volumeCtrl;
  late final TextEditingController _statusCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _emailCtrl;

  bool _initialized = false;

  static const _types = ['General', 'Radiology', 'Pathology', 'Cardiology', 'Neurology', 'Oncology', 'Pediatrics', 'Orthopedics', 'Multi-Specialty'];
  static const _statuses = ['Operational', 'Maintenance', 'Closed'];

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController();
    _typeCtrl = TextEditingController();
    _locationCtrl = TextEditingController();
    _directorCtrl = TextEditingController();
    _machinesActiveCtrl = TextEditingController();
    _machinesTotalCtrl = TextEditingController();
    _capacityCtrl = TextEditingController();
    _volumeCtrl = TextEditingController();
    _statusCtrl = TextEditingController();
    _phoneCtrl = TextEditingController();
    _emailCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _typeCtrl.dispose();
    _locationCtrl.dispose();
    _directorCtrl.dispose();
    _machinesActiveCtrl.dispose();
    _machinesTotalCtrl.dispose();
    _capacityCtrl.dispose();
    _volumeCtrl.dispose();
    _statusCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  void _initializeIfNeeded(LabCenter? item) {
    if (_initialized || item == null) return;
    _nameCtrl.text = item.centerName;
    _typeCtrl.text = item.centerType;
    _locationCtrl.text = item.location;
    _directorCtrl.text = item.labDirector;
    _machinesActiveCtrl.text = '${item.machinesActive}';
    _machinesTotalCtrl.text = '${item.machinesTotal}';
    _capacityCtrl.text = '${item.dailyTestCapacity}';
    _volumeCtrl.text = '${item.currentDailyVolume}';
    _statusCtrl.text = item.operationalStatus;
    _phoneCtrl.text = item.phone;
    _emailCtrl.text = item.email;
    _initialized = true;
  }

  @override
  Widget build(BuildContext context) {
    final requiredPermission = widget.id.isEmpty ? Permission.diagAdminCreate : Permission.diagAdminEdit;
    final canSave = ref.watch(rbacServiceProvider).can(requiredPermission);

    return CrudFormScreen<LabCenter>(
      provider: labCenterFormProvider,
      id: widget.id,
      title: widget.id.isEmpty ? 'New Lab Center' : 'Edit Lab Center',
      builder: (context, item, onSubmit) {
        _initializeIfNeeded(item);

        return Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FormSection(
                title: 'Center Information',
                description: 'Basic details about the diagnostic center',
                children: [
                  AppTextField(
                    controller: _nameCtrl,
                    label: 'Center Name',
                    prefixIcon: const Icon(Icons.local_hospital_rounded),
                    validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  ),
                  AppDropdown<String>(
                    label: 'Center Type',
                    prefixIcon: const Icon(Icons.science_rounded),
                    value: _typeCtrl.text.isEmpty ? 'General' : _typeCtrl.text,
                    items: _types.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                    onChanged: (v) => _typeCtrl.text = v ?? 'General',
                  ),
                  AppTextField(
                    controller: _locationCtrl,
                    label: 'Location',
                    prefixIcon: const Icon(Icons.location_on_rounded),
                    validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  ),
                  AppTextField(
                    controller: _directorCtrl,
                    label: 'Lab Director',
                    prefixIcon: const Icon(Icons.person_rounded),
                    validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  ),
                ],
              ),

              FormSection(
                title: 'Contact Information',
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _phoneCtrl,
                          label: 'Phone',
                          prefixIcon: const Icon(Icons.phone_rounded),
                          keyboardType: TextInputType.phone,
                          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: AppTextField(
                          controller: _emailCtrl,
                          label: 'Email',
                          prefixIcon: const Icon(Icons.email_rounded),
                          keyboardType: TextInputType.emailAddress,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              FormSection(
                title: 'Operations',
                description: 'Capacity and operational metrics',
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _machinesActiveCtrl,
                          label: 'Machines Active',
                          prefixIcon: const Icon(Icons.check_circle_outline_rounded),
                          keyboardType: TextInputType.number,
                          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: AppTextField(
                          controller: _machinesTotalCtrl,
                          label: 'Machines Total',
                          prefixIcon: const Icon(Icons.precision_manufacturing_rounded),
                          keyboardType: TextInputType.number,
                          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _capacityCtrl,
                          label: 'Daily Test Capacity',
                          prefixIcon: const Icon(Icons.speed_rounded),
                          keyboardType: TextInputType.number,
                          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: AppTextField(
                          controller: _volumeCtrl,
                          label: 'Current Daily Volume',
                          prefixIcon: const Icon(Icons.analytics_rounded),
                          keyboardType: TextInputType.number,
                          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ),
                    ],
                  ),
                  AppDropdown<String>(
                    label: 'Operational Status',
                    prefixIcon: const Icon(Icons.info_outline_rounded),
                    value: _statusCtrl.text.isEmpty ? 'Operational' : _statusCtrl.text,
                    items: _statuses.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                    onChanged: (v) => _statusCtrl.text = v ?? 'Operational',
                  ),
                ],
              ),

              const SizedBox(height: 24),
              AppButton(
                text: 'Save Center',
                variant: AppButtonVariant.gradient,
                fullWidth: true,
                icon: Icons.save_rounded,
                onPressed: !canSave
                    ? null
                    : () async {
                  if (!_formKey.currentState!.validate()) return;
                  final updated = LabCenter(
                    id: widget.id,
                    centerName: _nameCtrl.text.trim(),
                    centerType: _typeCtrl.text.isEmpty ? 'General' : _typeCtrl.text,
                    location: _locationCtrl.text.trim(),
                    labDirector: _directorCtrl.text.trim(),
                    machinesActive: int.tryParse(_machinesActiveCtrl.text) ?? 0,
                    machinesTotal: int.tryParse(_machinesTotalCtrl.text) ?? 0,
                    dailyTestCapacity: int.tryParse(_capacityCtrl.text) ?? 0,
                    currentDailyVolume: int.tryParse(_volumeCtrl.text) ?? 0,
                    operationalStatus: _statusCtrl.text.isEmpty ? 'Operational' : _statusCtrl.text,
                    phone: _phoneCtrl.text.trim(),
                    email: _emailCtrl.text.trim(),
                  );
                  final result = await onSubmit(updated);
                  if (result.isSuccess && mounted) context.pop();
                },
              ),
              if (!canSave)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    'You do not have permission to save this record.',
                    style: TextStyle(color: AppTheme.error, fontSize: 13),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}