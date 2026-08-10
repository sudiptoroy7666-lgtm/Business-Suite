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
import 'models/distributor_lead.dart';
import 'seed_crm_vm.dart';

class DistributorLeadsListScreen extends ConsumerWidget {
  const DistributorLeadsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canCreate = ref.watch(rbacServiceProvider).can(Permission.seedCrmCreate);

    return AppScaffold(
      title: 'Seed Distributors',
      showBackButton: true,
      floatingActionButton: canCreate
          ? FloatingActionButton(
              onPressed: () => context.push('/seed-crm/distributors/new'),
              child: const Icon(Icons.add),
            )
          : null,
      child: CrudListScreen<DistributorLead>(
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
      ),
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

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                _SectionCard(
                  title: 'Business Information',
                  child: Column(
                    children: [
                      AppTextField(
                        controller: _businessNameCtrl,
                        label: 'Business Name',
                        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      AppTextField(
                        controller: _contactPersonCtrl,
                        label: 'Contact Person',
                        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      AppTextField(
                        controller: _phoneCtrl,
                        label: 'Phone',
                        keyboardType: TextInputType.phone,
                        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      AppTextField(
                        controller: _emailCtrl,
                        label: 'Email',
                        keyboardType: TextInputType.emailAddress,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                _SectionCard(
                  title: 'Seed Distribution Details',
                  child: Column(
                    children: [
                      AppDropdown<String>(
                        label: 'Region',
                        value: _selectedRegion,
                        items: _regions.map((r) => DropdownMenuItem(value: r, child: Text(r))).toList(),
                        onChanged: (v) => setState(() => _selectedRegion = v ?? 'North Zone'),
                      ),
                      const SizedBox(height: 12),
                      AppDropdown<String>(
                        label: 'Seed Category',
                        value: _selectedCategory,
                        items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                        onChanged: (v) => setState(() => _selectedCategory = v ?? 'Hybrid Maize'),
                      ),
                      const SizedBox(height: 12),
                      AppTextField(
                        controller: _volumeCtrl,
                        label: 'Estimated Volume (kg)',
                        keyboardType: TextInputType.number,
                        validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      AppDropdown<String>(
                        label: 'Status',
                        value: _selectedStatus,
                        items: _statuses.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                        onChanged: (v) => setState(() => _selectedStatus = v ?? 'New'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                _SectionCard(
                  title: 'Notes',
                  child: Column(
                    children: [
                      AppTextField(
                        controller: _notesCtrl,
                        label: 'Notes',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                AppButton(
                  text: 'Save Distributor',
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

