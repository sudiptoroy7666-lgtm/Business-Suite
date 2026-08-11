// lib/features/manufacturing_hrm/manufacturing_hrm_screens.dart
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
import '../../core/widgets/form_section.dart';
import '../../app/theme.dart';
import 'manufacturing_hrm_vm.dart';
import 'models/factory_worker.dart';

class FactoryWorkersListScreen extends ConsumerWidget {
  const FactoryWorkersListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canCreate = ref.watch(rbacServiceProvider).can(Permission.mfgHrmCreate);

    return CrudListScreen<FactoryWorker>(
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

        return Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FormSection(
                title: 'Worker Information',
                description: 'Personal and employment details',
                children: [
                  AppTextField(
                    controller: _fullNameCtrl,
                    label: 'Full Name',
                    prefixIcon: const Icon(Icons.person_rounded),
                    validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  ),
                  AppTextField(
                    controller: _badgeIdCtrl,
                    label: 'Badge ID',
                    prefixIcon: const Icon(Icons.badge_rounded),
                    validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _departmentCtrl,
                          label: 'Department',
                          prefixIcon: const Icon(Icons.apartment_rounded),
                          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: AppTextField(
                          controller: _designationCtrl,
                          label: 'Designation',
                          prefixIcon: const Icon(Icons.work_rounded),
                          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              FormSection(
                title: 'Employment Details',
                description: 'Shift, employment type, and compensation',
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: AppDropdown<String>(
                          label: 'Shift Type',
                          prefixIcon: const Icon(Icons.access_time_rounded),
                          value: _selectedShift,
                          items: _shifts.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                          onChanged: (v) => setState(() => _selectedShift = v ?? 'Day'),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: AppDropdown<String>(
                          label: 'Employment Type',
                          prefixIcon: const Icon(Icons.work_history_rounded),
                          value: _selectedEmployment,
                          items: _employments.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                          onChanged: (v) => setState(() => _selectedEmployment = v ?? 'Full-time'),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _rateCtrl,
                          label: 'Daily Rate (Minor Units)',
                          prefixIcon: const Icon(Icons.attach_money_rounded),
                          keyboardType: TextInputType.number,
                          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: AppTextField(
                          controller: _joinDateCtrl,
                          label: 'Join Date',
                          prefixIcon: const Icon(Icons.calendar_today_rounded),
                          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ),
                    ],
                  ),
                  AppDropdown<String>(
                    label: 'Status',
                    prefixIcon: const Icon(Icons.info_outline_rounded),
                    value: _selectedStatus,
                    items: _statuses.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                    onChanged: (v) => setState(() => _selectedStatus = v ?? 'Active'),
                  ),
                ],
              ),

              const SizedBox(height: 24),
              AppButton(
                text: 'Save Worker',
                variant: AppButtonVariant.gradient,
                fullWidth: true,
                icon: Icons.save_rounded,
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