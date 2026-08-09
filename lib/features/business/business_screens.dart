import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/generic_crud/crud_list_screen.dart';
import '../../core/generic_crud/crud_form_screen.dart';
import '../../core/generic_crud/column_spec.dart';
import '../../core/network/api_exception.dart';
import '../../core/network/api_result.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/app_button.dart';
import '../../core/rbac/permission.dart';
import '../../core/rbac/permission_guard.dart';
import '../../core/rbac/rbac_service.dart';
import 'business_vm.dart';
import 'models/branch.dart';

class BranchesListScreen extends ConsumerWidget {
  const BranchesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canCreate =
        ref.watch(rbacServiceProvider).can(Permission.businessBranchCreate);

    return CrudListScreen<Branch>(
      provider: branchesListProvider,
      title: 'Business Branches',
      rowKey: (b) => b.id,
      searchable: true,
      columns: [
        ColumnSpec('Name', _branchName),
        ColumnSpec('Location', _branchLocation),
        ColumnSpec('Manager', _branchManager),
      ],
      onRowTap: (b) => context.push('/business/branches/${b.id}'),
      onCreate: canCreate ? () => context.push('/business/branches/new') : null,
    );
  }

  static String _branchName(Branch b) => b.name;
  static String _branchLocation(Branch b) => b.location;
  static String _branchManager(Branch b) => b.managerName;
}

class BranchFormScreen extends ConsumerStatefulWidget {
  final String id;

  const BranchFormScreen({
    super.key,
    required this.id,
  });

  @override
  ConsumerState<BranchFormScreen> createState() => _BranchFormScreenState();
}

class _BranchFormScreenState extends ConsumerState<BranchFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _locationController;
  late final TextEditingController _managerController;

  bool _initialized = false;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController();
    _locationController = TextEditingController();
    _managerController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    _managerController.dispose();
    super.dispose();
  }

  void _initializeIfNeeded(Branch? item) {
    if (_initialized || item == null) return;

    _nameController.text = item.name;
    _locationController.text = item.location;
    _managerController.text = item.managerName;

    _initialized = true;
  }

  @override
  Widget build(BuildContext context) {
    final requiredPermission = widget.id.isEmpty
        ? Permission.businessBranchCreate
        : Permission.businessBranchEdit;

    final canSave = ref.watch(rbacServiceProvider).can(requiredPermission);

    return CrudFormScreen<Branch>(
      provider: branchFormProvider,
      id: widget.id,
      title: widget.id.isEmpty ? 'New Branch' : 'Edit Branch',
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
                  label: 'Branch Name',
                  validator: (value) => value == null || value.isEmpty
                      ? 'Branch name is required'
                      : null,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  controller: _locationController,
                  label: 'Location',
                  validator: (value) => value == null || value.isEmpty
                      ? 'Location is required'
                      : null,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  controller: _managerController,
                  label: 'Manager Name',
                ),
                const SizedBox(height: 32),
                AppButton(
                  text: 'Save Branch',
                  onPressed: !canSave
                      ? null
                      : () async {
                          if (!_formKey.currentState!.validate()) return;

                          final updatedBranch = Branch(
                            id: widget.id,
                            name: _nameController.text.trim(),
                            location: _locationController.text.trim(),
                            managerName: _managerController.text.trim(),
                          );

                          final Result<Branch, AppException> result =
                              await onSubmit(updatedBranch);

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
