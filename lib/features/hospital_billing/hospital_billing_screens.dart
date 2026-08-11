// lib/features/hospital_billing/hospital_billing_screens.dart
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
import 'hospital_billing_vm.dart';
import 'models/patient_bill.dart';

class PatientBillsListScreen extends ConsumerWidget {
  const PatientBillsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canCreate = ref.watch(rbacServiceProvider).can(Permission.hospBillCreate);

    return CrudListScreen<PatientBill>(
        provider: patientBillsListProvider,
        title: 'Patient Bills',
        rowKey: (bill) => bill.id,
        searchable: true,
        columns: const [
          ColumnSpec('Patient', _patientName),
          ColumnSpec('Procedure', _procedureName),
          ColumnSpec('Ward', _wardType),
          ColumnSpec('Amount', _amount),
          ColumnSpec('Date', _billingDate),
          ColumnSpec('Status', _status),
        ],
        onRowTap: (bill) => context.push('/hospital/patient-bills/${bill.id}'),
        onCreate: canCreate ? () => context.push('/hospital/patient-bills/new') : null,

    );
  }

  static String _patientName(PatientBill b) => b.patientName;
  static String _procedureName(PatientBill b) => b.procedureName;
  static String _wardType(PatientBill b) => b.wardType;
  static String _amount(PatientBill b) => '\$${(b.amountMinor / 100).toStringAsFixed(2)}';
  static String _billingDate(PatientBill b) => DateFormat.yMMMd().format(b.billingDate);
  static String _status(PatientBill b) => b.status;
}

class PatientBillFormScreen extends ConsumerStatefulWidget {
  final String id;
  const PatientBillFormScreen({super.key, required this.id});

  @override
  ConsumerState<PatientBillFormScreen> createState() => _PatientBillFormScreenState();
}

class _PatientBillFormScreenState extends ConsumerState<PatientBillFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _patientNameCtrl;
  late final TextEditingController _mrnCtrl;
  late final TextEditingController _wardCtrl;
  late final TextEditingController _procedureCodeCtrl;
  late final TextEditingController _procedureNameCtrl;
  late final TextEditingController _amountCtrl;
  late final TextEditingController _billingDateCtrl;
  late final TextEditingController _insuranceCtrl;
  late final TextEditingController _coverageCtrl;
  late final TextEditingController _doctorCtrl;

  String _selectedStatus = 'Pending';
  bool _initialized = false;

  static const _statuses = ['Pending', 'Paid', 'Insurance', 'Cancelled'];

  @override
  void initState() {
    super.initState();
    _patientNameCtrl = TextEditingController();
    _mrnCtrl = TextEditingController();
    _wardCtrl = TextEditingController();
    _procedureCodeCtrl = TextEditingController();
    _procedureNameCtrl = TextEditingController();
    _amountCtrl = TextEditingController();
    _billingDateCtrl = TextEditingController();
    _insuranceCtrl = TextEditingController();
    _coverageCtrl = TextEditingController();
    _doctorCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _patientNameCtrl.dispose();
    _mrnCtrl.dispose();
    _wardCtrl.dispose();
    _procedureCodeCtrl.dispose();
    _procedureNameCtrl.dispose();
    _amountCtrl.dispose();
    _billingDateCtrl.dispose();
    _insuranceCtrl.dispose();
    _coverageCtrl.dispose();
    _doctorCtrl.dispose();
    super.dispose();
  }

  void _initializeIfNeeded(PatientBill? item) {
    if (_initialized || item == null) return;
    _patientNameCtrl.text = item.patientName;
    _mrnCtrl.text = item.medicalRecordNumber;
    _wardCtrl.text = item.wardType;
    _procedureCodeCtrl.text = item.procedureCode;
    _procedureNameCtrl.text = item.procedureName;
    _amountCtrl.text = '${item.amountMinor}';
    _billingDateCtrl.text = DateFormat.yMMMd().format(item.billingDate);
    _insuranceCtrl.text = item.insuranceProvider;
    _coverageCtrl.text = '${item.insuranceCoveragePercent}';
    _doctorCtrl.text = item.attendingDoctor;
    _selectedStatus = item.status;
    _initialized = true;
  }

  @override
  Widget build(BuildContext context) {
    final requiredPermission = widget.id.isEmpty ? Permission.hospBillCreate : Permission.hospBillEdit;
    final canSave = ref.watch(rbacServiceProvider).can(requiredPermission);

    return CrudFormScreen<PatientBill>(
      provider: patientBillFormProvider,
      id: widget.id,
      title: widget.id.isEmpty ? 'New Patient Bill' : 'Edit Patient Bill',
      builder: (context, item, onSubmit) {
        _initializeIfNeeded(item);

        return Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FormSection(
                title: 'Patient Information',
                description: 'Details about the patient',
                children: [
                  AppTextField(
                    controller: _patientNameCtrl,
                    label: 'Patient Name',
                    prefixIcon: const Icon(Icons.person_rounded),
                    validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  ),
                  AppTextField(
                    controller: _mrnCtrl,
                    label: 'Medical Record Number',
                    prefixIcon: const Icon(Icons.badge_rounded),
                    validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: AppDropdown<String>(
                          label: 'Ward Type',
                          prefixIcon: const Icon(Icons.meeting_room_rounded),
                          value: _wardCtrl.text.isEmpty ? 'General' : _wardCtrl.text,
                          items: ['General', 'ICU', 'Private', 'Emergency'].map((w) => DropdownMenuItem(value: w, child: Text(w))).toList(),
                          onChanged: (v) => _wardCtrl.text = v ?? 'General',
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: AppTextField(
                          controller: _doctorCtrl,
                          label: 'Attending Doctor',
                          prefixIcon: const Icon(Icons.medical_services_rounded),
                          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              FormSection(
                title: 'Procedure Details',
                description: 'Information about the medical procedure',
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _procedureCodeCtrl,
                          label: 'Procedure Code',
                          prefixIcon: const Icon(Icons.code_rounded),
                          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: AppTextField(
                          controller: _procedureNameCtrl,
                          label: 'Procedure Name',
                          prefixIcon: const Icon(Icons.local_hospital_rounded),
                          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _amountCtrl,
                          label: 'Amount (Minor Units)',
                          prefixIcon: const Icon(Icons.attach_money_rounded),
                          keyboardType: TextInputType.number,
                          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: AppTextField(
                          controller: _billingDateCtrl,
                          label: 'Billing Date',
                          prefixIcon: const Icon(Icons.calendar_today_rounded),
                          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              FormSection(
                title: 'Insurance Information',
                description: 'Insurance coverage details',
                children: [
                  AppTextField(
                    controller: _insuranceCtrl,
                    label: 'Insurance Provider',
                    prefixIcon: const Icon(Icons.health_and_safety_rounded),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _coverageCtrl,
                          label: 'Coverage %',
                          prefixIcon: const Icon(Icons.percent_rounded),
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: AppDropdown<String>(
                          label: 'Status',
                          prefixIcon: const Icon(Icons.info_outline_rounded),
                          value: _selectedStatus,
                          items: _statuses.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                          onChanged: (v) => setState(() => _selectedStatus = v ?? 'Pending'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 24),
              AppButton(
                text: 'Save Bill',
                variant: AppButtonVariant.gradient,
                fullWidth: true,
                icon: Icons.save_rounded,
                onPressed: !canSave
                    ? null
                    : () async {
                  if (!_formKey.currentState!.validate()) return;
                  final billingDate = DateFormat.yMMMd().tryParse(_billingDateCtrl.text.trim()) ?? DateTime.now();
                  final updated = PatientBill(
                    id: widget.id,
                    patientName: _patientNameCtrl.text.trim(),
                    medicalRecordNumber: _mrnCtrl.text.trim(),
                    wardType: _wardCtrl.text.isEmpty ? 'General' : _wardCtrl.text,
                    procedureCode: _procedureCodeCtrl.text.trim(),
                    procedureName: _procedureNameCtrl.text.trim(),
                    amountMinor: int.tryParse(_amountCtrl.text) ?? 0,
                    billingDate: billingDate,
                    status: _selectedStatus,
                    insuranceProvider: _insuranceCtrl.text.trim(),
                    insuranceCoveragePercent: int.tryParse(_coverageCtrl.text) ?? 0,
                    attendingDoctor: _doctorCtrl.text.trim(),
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