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
import 'diagnostic_admin_vm.dart';
import 'models/lab_center.dart';

class LabCentersListScreen extends ConsumerWidget {
  const LabCentersListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canCreate = ref.watch(rbacServiceProvider).can(Permission.diagAdminCreate);

    return AppScaffold(
      title: 'Lab Centers',
      showBackButton: true,
      floatingActionButton: canCreate
          ? FloatingActionButton(
              onPressed: () => context.push('/diagnostic/lab-centers/new'),
              child: const Icon(Icons.add),
            )
          : null,
      child: CrudListScreen<LabCenter>(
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
      ),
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

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                _SectionCard(
                  title: 'Center Information',
                  child: Column(
                    children: [
                      AppTextField(
                        controller: _nameCtrl,
                        label: 'Center Name',
                        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      AppDropdown<String>(
                        label: 'Center Type',
                        value: _typeCtrl.text.isEmpty ? 'General' : _typeCtrl.text,
                        items: _types.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                        onChanged: (v) => _typeCtrl.text = v ?? 'General',
                      ),
                      const SizedBox(height: 12),
                      AppTextField(
                        controller: _locationCtrl,
                        label: 'Location',
                        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      AppTextField(
                        controller: _directorCtrl,
                        label: 'Lab Director',
                        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      AppTextField(
                        controller: _phoneCtrl,
                        label: 'Phone',
                        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      AppTextField(
                        controller: _emailCtrl,
                        label: 'Email',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                _SectionCard(
                  title: 'Operations',
                  child: Column(
                    children: [
                      AppTextField(
                        controller: _machinesActiveCtrl,
                        label: 'Machines Active',
                        keyboardType: TextInputType.number,
                        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      AppTextField(
                        controller: _machinesTotalCtrl,
                        label: 'Machines Total',
                        keyboardType: TextInputType.number,
                        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      AppTextField(
                        controller: _capacityCtrl,
                        label: 'Daily Test Capacity',
                        keyboardType: TextInputType.number,
                        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      AppTextField(
                        controller: _volumeCtrl,
                        label: 'Current Daily Volume',
                        keyboardType: TextInputType.number,
                        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      AppDropdown<String>(
                        label: 'Operational Status',
                        value: _statusCtrl.text.isEmpty ? 'Operational' : _statusCtrl.text,
                        items: _statuses.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                        onChanged: (v) => _statusCtrl.text = v ?? 'Operational',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                AppButton(
                  text: 'Save Center',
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
                  const Padding(
                    padding: EdgeInsets.only(top: 12),
                    child: Text(
                      'You do not have permission to save this record.',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _SectionCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}
