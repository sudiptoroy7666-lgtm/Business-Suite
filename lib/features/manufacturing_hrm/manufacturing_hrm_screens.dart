import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/generic_crud/column_spec.dart';
import '../../core/generic_crud/crud_form_screen.dart';
import '../../core/generic_crud/crud_list_screen.dart';
import '../../core/rbac/permission.dart';
import '../../core/rbac/permission_guard.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/app_dropdown.dart';
import '../../core/widgets/app_text_field.dart';
import 'manufacturing_hrm_vm.dart';
import 'models/factory_worker.dart';

class FactoryWorkersListScreen extends ConsumerWidget {
  const FactoryWorkersListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canCreate = ref.watch(rbacServiceProvider).can(Permission.mfgHrmCreate);

    return AppScaffold(
      title: 'Factory Workers',
      showBackButton: true,
      floatingActionButton: canCreate
          ? FloatingActionButton(
              onPressed: () => context.push('/manufacturing/workers/new'),
              child: const Icon(Icons.add),
            )
          : null,
      child: CrudListScreen<FactoryWorker>(
        provider: factoryWorkersListProvider,
        title: 'Factory Workers',
        rowKey: (worker) => worker.id,
        searchable: true,
        columns: const [
          ColumnSpec('Name', _fullName),
          ColumnSpec('Badge ID', _badgeId),
          ColumnSpec('Department', _department),
          ColumnSpec('Shift', _shiftType),
          ColumnSpec('Join Date', _joinDate),
          ColumnSpec('Status', _status),
        ],
        onRowTap: (worker) => context.push('/manufacturing/workers/${worker.id}'),
        onCreate: canCreate ? () => context.push('/manufacturing/workers/new') : null,
      ),
    );
  }

  static String _fullName(FactoryWorker w) => w.fullName;
  static String _badgeId(FactoryWorker w) => w.workerBadgeId;
  static String _department(FactoryWorker w) => w.department;
  static String _shiftType(FactoryWorker w) => w.shiftType;
  static String _joinDate(FactoryWorker w) => DateFormat.yMMMd().format(w.joinDate);
  static String _status(FactoryWorker w) => w.status;
}

class FactoryWorkerFormScreen extends ConsumerStatefulWidget {
  final String id;
  const FactoryWorkerFormScreen({super.key, required this.id});

  @override
  ConsumerState<FactoryWorkerFormScreen> createState() => _FactoryWorkerFormScreenState();
}

class _FactoryWorkerFormScreenState extends ConsumerState<FactoryWorkerFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _fullNameCtrl;
  late final TextEditingController _badgeIdCtrl;
  late final TextEditingController _departmentCtrl;
  late final TextEditingController _designationCtrl;
  late final TextEditingController _rateCtrl;
  late final TextEditingController _joinDateCtrl;

  String _selectedShift = 'Day';
  String _selectedEmployment = 'Full-time';
  String _selectedStatus = 'Active';

  bool _initialized = false;

  static const _shifts = ['Day', 'Night', 'Rotational'];
  static const _employments = ['Full-time', 'Contract', 'Intern'];
  static const _statuses = ['Active', 'On Leave', 'Terminated'];

  @override
  void initState() {
    super.initState();
    _fullNameCtrl = TextEditingController();
    _badgeIdCtrl = TextEditingController();
    _departmentCtrl = TextEditingController();
    _designationCtrl = TextEditingController();
    _rateCtrl = TextEditingController();
    _joinDateCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _fullNameCtrl.dispose();
    _badgeIdCtrl.dispose();
    _departmentCtrl.dispose();
    _designationCtrl.dispose();
    _rateCtrl.dispose();
    _joinDateCtrl.dispose();
    super.dispose();
  }

  void _initializeIfNeeded(FactoryWorker? item) {
    if (_initialized || item == null) return;
    _fullNameCtrl.text = item.fullName;
    _badgeIdCtrl.text = item.workerBadgeId;
    _departmentCtrl.text = item.department;
    _designationCtrl.text = item.designation;
    _rateCtrl.text = '${item.dailyRateMinor}';
    _joinDateCtrl.text = DateFormat.yMMMd().format(item.joinDate);
    _selectedShift = item.shiftType;
    _selectedEmployment = item.employmentType;
    _selectedStatus = item.status;
    _initialized = true;
  }

  @override
  Widget build(BuildContext context) {
    final requiredPermission = widget.id.isEmpty ? Permission.mfgHrmCreate : Permission.mfgHrmEdit;
    final canSave = ref.watch(rbacServiceProvider).can(requiredPermission);

    return CrudFormScreen<FactoryWorker>(
      provider: factoryWorkerFormProvider,
      id: widget.id,
      title: widget.id.isEmpty ? 'New Worker' : 'Edit Worker',
      builder: (context, item, onSubmit) {
        _initializeIfNeeded(item);

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                _SectionCard(
                  title: 'Worker Information',
                  child: Column(
                    children: [
                      AppTextField(
                        controller: _fullNameCtrl,
                        label: 'Full Name',
                        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      AppTextField(
                        controller: _badgeIdCtrl,
                        label: 'Badge ID',
                        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      AppTextField(
                        controller: _departmentCtrl,
                        label: 'Department',
                        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      AppDropdown<String>(
                        label: 'Shift Type',
                        value: _selectedShift,
                        items: _shifts.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                        onChanged: (v) => setState(() => _selectedShift = v ?? 'Day'),
                      ),
                      const SizedBox(height: 12),
                      AppDropdown<String>(
                        label: 'Employment Type',
                        value: _selectedEmployment,
                        items: _employments.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                        onChanged: (v) => setState(() => _selectedEmployment = v ?? 'Full-time'),
                      ),
                      const SizedBox(height: 12),
                      AppTextField(
                        controller: _designationCtrl,
                        label: 'Designation',
                        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      AppTextField(
                        controller: _rateCtrl,
                        label: 'Daily Rate',
                        keyboardType: TextInputType.number,
                        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      AppTextField(
                        controller: _joinDateCtrl,
                        label: 'Join Date',
                        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      AppDropdown<String>(
                        label: 'Status',
                        value: _selectedStatus,
                        items: _statuses.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                        onChanged: (v) => setState(() => _selectedStatus = v ?? 'Active'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                      AppButton(
                  text: 'Save Worker',
                  onPressed: !canSave
                      ? null
                      : () async {
                          if (!_formKey.currentState!.validate()) return;
                          final joinDate = DateFormat.yMMMd().tryParse(_joinDateCtrl.text.trim()) ?? DateTime.now();
                          final updated = FactoryWorker(
                            id: widget.id,
                            fullName: _fullNameCtrl.text.trim(),
                            workerBadgeId: _badgeIdCtrl.text.trim(),
                            department: _departmentCtrl.text.trim(),
                            shiftType: _selectedShift,
                            employmentType: _selectedEmployment,
                            designation: _designationCtrl.text.trim(),
                            dailyRateMinor: int.tryParse(_rateCtrl.text) ?? 0,
                            status: _selectedStatus,
                            joinDate: joinDate,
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


