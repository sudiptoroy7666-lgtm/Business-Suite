import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/generic_crud/column_spec.dart';
import '../../core/generic_crud/crud_form_screen.dart';
import '../../core/generic_crud/crud_list_screen.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/rbac/permission.dart';
import '../../core/rbac/permission_guard.dart';
import '../../core/rbac/rbac_service.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_text_field.dart';
import 'crm_vm.dart';
import 'models/lead.dart';

class LeadsListScreen extends ConsumerWidget {
  const LeadsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canCreate =
        ref.watch(rbacServiceProvider).can(Permission.crmLeadCreate);

    return CrudListScreen<Lead>(
      provider: leadsListProvider,
      title: 'CRM Leads',
      rowKey: (lead) => lead.id,
      searchable: true,
      columns: [
        ColumnSpec('Name', _leadName),
        ColumnSpec('Company', _leadCompany),
        ColumnSpec('Stage', _leadStage),
      ],
      onRowTap: (lead) => context.push('/crm/leads/${lead.id}'),
      onCreate: canCreate ? () => context.push('/crm/leads/new') : null,
    );
  }

  static String _leadName(Lead lead) => lead.name;
  static String _leadCompany(Lead lead) => lead.company;
  static String _leadStage(Lead lead) => lead.stage;
}

class LeadFormScreen extends ConsumerStatefulWidget {
  final String id;

  const LeadFormScreen({
    super.key,
    required this.id,
  });

  @override
  ConsumerState<LeadFormScreen> createState() => _LeadFormScreenState();
}

class _LeadFormScreenState extends ConsumerState<LeadFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _companyController;
  late final TextEditingController _stageController;

  bool _initialized = false;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController();
    _companyController = TextEditingController();
    _stageController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _companyController.dispose();
    _stageController.dispose();
    super.dispose();
  }

  void _initializeIfNeeded(Lead? item) {
    if (_initialized || item == null) return;

    _nameController.text = item.name;
    _companyController.text = item.company;
    _stageController.text = item.stage;

    _initialized = true;
  }

  @override
  Widget build(BuildContext context) {
    final requiredPermission = widget.id.isEmpty
        ? Permission.crmLeadCreate
        : Permission.crmLeadEdit;

    final canSave = ref.watch(rbacServiceProvider).can(requiredPermission);

    return CrudFormScreen<Lead>(
      provider: leadFormProvider,
      id: widget.id,
      title: widget.id.isEmpty ? 'New Lead' : 'Edit Lead',
      builder: (context, item, onSubmit) {
        _initializeIfNeeded(item);

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTextField(
                  controller: _nameController,
                  label: 'Name',
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Name is required' : null,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  controller: _companyController,
                  label: 'Company',
                  validator: (value) => value == null || value.isEmpty
                      ? 'Company is required'
                      : null,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  controller: _stageController,
                  label: 'Stage',
                ),
                const SizedBox(height: 32),
                AppButton(
                  text: 'Save Lead',
                  onPressed: !canSave
                      ? null
                      : () async {
                          if (!_formKey.currentState!.validate()) return;

                          final updatedLead = Lead(
                            id: widget.id,
                            name: _nameController.text.trim(),
                            company: _companyController.text.trim(),
                            stage: _stageController.text.trim().isEmpty
                                ? 'New'
                                : _stageController.text.trim(),
                          );

                          final Result<Lead, AppException> result =
                              await onSubmit(updatedLead);

                          if (result.isSuccess && mounted) {
                            context.pop();
                          }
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
