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
import 'hrm_vm.dart';
import 'models/employee.dart';

class EmployeesListScreen extends ConsumerWidget {
  const EmployeesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canCreate =
        ref.watch(rbacServiceProvider).can(Permission.hrmEmployeeCreate);

    return CrudListScreen<Employee>(
      provider: employeesListProvider,
      title: 'HRM Employees',
      rowKey: (e) => e.id,
      searchable: true,
      columns: [
        ColumnSpec('Name', _employeeName),
        ColumnSpec('Department', _employeeDepartment),
        ColumnSpec('Role', _employeeRole),
      ],
      onRowTap: (e) => context.push('/hrm/employees/${e.id}'),
      onCreate: canCreate ? () => context.push('/hrm/employees/new') : null,
    );
  }

  static String _employeeName(Employee e) => e.name;
  static String _employeeDepartment(Employee e) => e.department;
  static String _employeeRole(Employee e) => e.role;
}

class EmployeeFormScreen extends ConsumerStatefulWidget {
  final String id;

  const EmployeeFormScreen({
    super.key,
    required this.id,
  });

  @override
  ConsumerState<EmployeeFormScreen> createState() => _EmployeeFormScreenState();
}

class _EmployeeFormScreenState extends ConsumerState<EmployeeFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _departmentController;
  late final TextEditingController _roleController;

  bool _initialized = false;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController();
    _departmentController = TextEditingController();
    _roleController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _departmentController.dispose();
    _roleController.dispose();
    super.dispose();
  }

  void _initializeIfNeeded(Employee? item) {
    if (_initialized || item == null) return;

    _nameController.text = item.name;
    _departmentController.text = item.department;
    _roleController.text = item.role;

    _initialized = true;
  }

  @override
  Widget build(BuildContext context) {
    final requiredPermission = widget.id.isEmpty
        ? Permission.hrmEmployeeCreate
        : Permission.hrmEmployeeEdit;

    final canSave = ref.watch(rbacServiceProvider).can(requiredPermission);

    return CrudFormScreen<Employee>(
      provider: employeeFormProvider,
      id: widget.id,
      title: widget.id.isEmpty ? 'New Employee' : 'Edit Employee',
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
                  controller: _departmentController,
                  label: 'Department',
                  validator: (value) => value == null || value.isEmpty
                      ? 'Department is required'
                      : null,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  controller: _roleController,
                  label: 'Role',
                ),
                const SizedBox(height: 32),
                AppButton(
                  text: 'Save Employee',
                  onPressed: !canSave
                      ? null
                      : () async {
                          if (!_formKey.currentState!.validate()) return;

                          final updatedEmployee = Employee(
                            id: widget.id,
                            name: _nameController.text.trim(),
                            department: _departmentController.text.trim(),
                            role: _roleController.text.trim().isEmpty
                                ? 'Staff'
                                : _roleController.text.trim(),
                          );

                          final Result<Employee, AppException> result =
                              await onSubmit(updatedEmployee);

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
