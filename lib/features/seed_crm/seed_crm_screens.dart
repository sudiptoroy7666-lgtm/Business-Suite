// lib/features/seed_crm/seed_crm_screens.dart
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
import 'models/distributor_lead.dart';
import 'seed_crm_vm.dart';

class DistributorLeadsListScreen extends ConsumerWidget {
  const DistributorLeadsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canCreate = ref.watch(rbacServiceProvider).can(Permission.seedCrmCreate);

    return CrudListScreen<DistributorLead>(
        provider: distributorLeadsListProvider,
        title: 'Seed Distributors',
        rowKey: (lead) => lead.id,
        searchable: true,
        columns: const [
          ColumnSpec('Business', _businessName),
          ColumnSpec('Region', _region),
          ColumnSpec('Category', _seedCategory),
          ColumnSpec('Volume (kg)', _volume),
          ColumnSpec('Status', _status),
        ],
        onRowTap: (lead) => context.push('/seed-crm/distributors/${lead.id}'),
        onCreate: canCreate ? () => context.push('/seed-crm/distributors/new') : null,

    );
  }

  static String _businessName(DistributorLead l) => l.businessName;
  static String _region(DistributorLead l) => l.region;
  static String _seedCategory(DistributorLead l) => l.seedCategory;
  static String _volume(DistributorLead l) => '${l.estimatedVolumeKg}';
  static String _status(DistributorLead l) => l.status;
}

class DistributorLeadFormScreen extends ConsumerStatefulWidget {
  final String id;
  const DistributorLeadFormScreen({super.key, required this.id});

  @override
  ConsumerState<DistributorLeadFormScreen> createState() => _DistributorLeadFormScreenState();
}

class _DistributorLeadFormScreenState extends ConsumerState<DistributorLeadFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _businessNameCtrl;
  late final TextEditingController _contactPersonCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _emailCtrl;
  late final TextEditingController _volumeCtrl;
  late final TextEditingController _notesCtrl;

  String _selectedRegion = 'North Zone';
  String _selectedCategory = 'Hybrid Maize';
  String _selectedStatus = 'New';

  bool _initialized = false;

  static const _regions = ['North Zone', 'South Zone', 'East Zone', 'West Zone', 'Central'];
  static const _categories = ['Hybrid Maize', 'OPV Rice', 'Cereal Wheat', 'Vegetable Tomato', 'Hybrid Sunflower'];
  static const _statuses = ['New', 'Contacted', 'Qualified', 'Negotiating', 'Closed'];

  @override
  void initState() {
    super.initState();
    _businessNameCtrl = TextEditingController();
    _contactPersonCtrl = TextEditingController();
    _phoneCtrl = TextEditingController();
    _emailCtrl = TextEditingController();
    _volumeCtrl = TextEditingController();
    _notesCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _businessNameCtrl.dispose();
    _contactPersonCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    _volumeCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  void _initializeIfNeeded(DistributorLead? item) {
    if (_initialized || item == null) return;
    _businessNameCtrl.text = item.businessName;
    _contactPersonCtrl.text = item.contactPerson;
    _phoneCtrl.text = item.phone;
    _emailCtrl.text = item.email;
    _volumeCtrl.text = '${item.estimatedVolumeKg}';
    _notesCtrl.text = item.notes;
    _selectedRegion = item.region;
    _selectedCategory = item.seedCategory;
    _selectedStatus = item.status;
    _initialized = true;
  }

  @override
  Widget build(BuildContext context) {
    final requiredPermission = widget.id.isEmpty ? Permission.seedCrmCreate : Permission.seedCrmEdit;
    final canSave = ref.watch(rbacServiceProvider).can(requiredPermission);

    return CrudFormScreen<DistributorLead>(
      provider: distributorLeadFormProvider,
      id: widget.id,
      title: widget.id.isEmpty ? 'New Distributor' : 'Edit Distributor',
      builder: (context, item, onSubmit) {
        _initializeIfNeeded(item);

        return Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FormSection(
                title: 'Business Information',
                description: 'Details about the distributor business',
                children: [
                  AppTextField(
                    controller: _businessNameCtrl,
                    label: 'Business Name',
                    prefixIcon: const Icon(Icons.business_rounded),
                    validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  ),
                  AppTextField(
                    controller: _contactPersonCtrl,
                    label: 'Contact Person',
                    prefixIcon: const Icon(Icons.person_rounded),
                    validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  ),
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
                title: 'Distribution Details',
                description: 'Seed category and volume information',
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: AppDropdown<String>(
                          label: 'Region',
                          prefixIcon: const Icon(Icons.map_rounded),
                          value: _selectedRegion,
                          items: _regions.map((r) => DropdownMenuItem(value: r, child: Text(r))).toList(),
                          onChanged: (v) => setState(() => _selectedRegion = v ?? 'North Zone'),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: AppDropdown<String>(
                          label: 'Seed Category',
                          prefixIcon: const Icon(Icons.eco_rounded),
                          value: _selectedCategory,
                          items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                          onChanged: (v) => setState(() => _selectedCategory = v ?? 'Hybrid Maize'),
                        ),
                      ),
                    ],
                  ),
                  AppTextField(
                    controller: _volumeCtrl,
                    label: 'Estimated Volume (kg)',
                    prefixIcon: const Icon(Icons.scale_rounded),
                    keyboardType: TextInputType.number,
                    validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  ),
                  AppDropdown<String>(
                    label: 'Status',
                    prefixIcon: const Icon(Icons.track_changes_rounded),
                    value: _selectedStatus,
                    items: _statuses.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                    onChanged: (v) => setState(() => _selectedStatus = v ?? 'New'),
                  ),
                ],
              ),

              FormSection(
                title: 'Additional Notes',
                children: [
                  AppTextField(
                    controller: _notesCtrl,
                    label: 'Notes',
                    prefixIcon: const Icon(Icons.note_rounded),
                    maxLines: 4,
                  ),
                ],
              ),

              const SizedBox(height: 24),
              AppButton(
                text: 'Save Distributor',
                variant: AppButtonVariant.gradient,
                fullWidth: true,
                icon: Icons.save_rounded,
                onPressed: !canSave
                    ? null
                    : () async {
                  if (!_formKey.currentState!.validate()) return;
                  final updated = DistributorLead(
                    id: widget.id,
                    businessName: _businessNameCtrl.text.trim(),
                    contactPerson: _contactPersonCtrl.text.trim(),
                    phone: _phoneCtrl.text.trim(),
                    email: _emailCtrl.text.trim(),
                    region: _selectedRegion,
                    seedCategory: _selectedCategory,
                    estimatedVolumeKg: int.tryParse(_volumeCtrl.text) ?? 0,
                    status: _selectedStatus,
                    notes: _notesCtrl.text.trim(),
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