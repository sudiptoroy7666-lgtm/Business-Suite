// lib/features/dental_inventory/dental_inventory_screens.dart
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
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/app_dropdown.dart';
import '../../core/widgets/form_section.dart';
import '../../app/theme.dart';
import 'dental_inventory_vm.dart';
import 'models/dental_supply.dart';

String computeExpiryStatus(DateTime expiryDate) {
  final days = expiryDate.difference(DateTime.now()).inDays;
  if (days < 0) return 'EXPIRED';
  if (days <= 30) return 'EXPIRING SOON';
  return 'OK';
}

class DentalSuppliesListScreen extends ConsumerWidget {
  const DentalSuppliesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canCreate = ref.watch(rbacServiceProvider).can(Permission.dentalInvCreate);

    return  CrudListScreen<DentalSupply>(
        provider: dentalSuppliesListProvider,
        title: 'Dental Supplies',
        rowKey: (supply) => supply.id,
        searchable: true,
        columns: const [
          ColumnSpec('Name', _name),
          ColumnSpec('SKU', _sku),
          ColumnSpec('Category', _category),
          ColumnSpec('Stock', _stock),
          ColumnSpec('Expiry', _expiry),
        ],
        onRowTap: (supply) => context.push('/dental/supplies/${supply.id}'),
        onCreate: canCreate ? () => context.push('/dental/supplies/new') : null,
    );
  }

  static String _name(DentalSupply s) => s.name;
  static String _sku(DentalSupply s) => s.sku;
  static String _category(DentalSupply s) => s.category;
  static String _stock(DentalSupply s) => '${s.stockQuantity}';
  static String _expiry(DentalSupply s) => computeExpiryStatus(s.expiryDate);
}

class DentalSupplyFormScreen extends ConsumerStatefulWidget {
  final String id;
  const DentalSupplyFormScreen({super.key, required this.id});

  @override
  ConsumerState<DentalSupplyFormScreen> createState() => _DentalSupplyFormScreenState();
}

class _DentalSupplyFormScreenState extends ConsumerState<DentalSupplyFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _skuCtrl;
  late final TextEditingController _categoryCtrl;
  late final TextEditingController _unitTypeCtrl;
  late final TextEditingController _stockCtrl;
  late final TextEditingController _reorderCtrl;
  late final TextEditingController _priceCtrl;
  late final TextEditingController _batchCtrl;
  late final TextEditingController _expiryCtrl;
  late final TextEditingController _manufacturerCtrl;
  late final TextEditingController _storageCtrl;

  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController();
    _skuCtrl = TextEditingController();
    _categoryCtrl = TextEditingController();
    _unitTypeCtrl = TextEditingController();
    _stockCtrl = TextEditingController();
    _reorderCtrl = TextEditingController();
    _priceCtrl = TextEditingController();
    _batchCtrl = TextEditingController();
    _expiryCtrl = TextEditingController();
    _manufacturerCtrl = TextEditingController();
    _storageCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _skuCtrl.dispose();
    _categoryCtrl.dispose();
    _unitTypeCtrl.dispose();
    _stockCtrl.dispose();
    _reorderCtrl.dispose();
    _priceCtrl.dispose();
    _batchCtrl.dispose();
    _expiryCtrl.dispose();
    _manufacturerCtrl.dispose();
    _storageCtrl.dispose();
    super.dispose();
  }

  void _initializeIfNeeded(DentalSupply? item) {
    if (_initialized || item == null) return;
    _nameCtrl.text = item.name;
    _skuCtrl.text = item.sku;
    _categoryCtrl.text = item.category;
    _unitTypeCtrl.text = item.unitType;
    _stockCtrl.text = '${item.stockQuantity}';
    _reorderCtrl.text = '${item.reorderLevel}';
    _priceCtrl.text = '${item.unitPriceMinor}';
    _batchCtrl.text = item.batchNumber;
    _expiryCtrl.text = DateFormat.yMMMd().format(item.expiryDate);
    _manufacturerCtrl.text = item.manufacturer;
    _storageCtrl.text = item.storageCondition;
    _initialized = true;
  }

  @override
  Widget build(BuildContext context) {
    final requiredPermission = widget.id.isEmpty ? Permission.dentalInvCreate : Permission.dentalInvEdit;
    final canSave = ref.watch(rbacServiceProvider).can(requiredPermission);

    return CrudFormScreen<DentalSupply>(
      provider: dentalSupplyFormProvider,
      id: widget.id,
      title: widget.id.isEmpty ? 'New Dental Supply' : 'Edit Dental Supply',
      builder: (context, item, onSubmit) {
        _initializeIfNeeded(item);

        return Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FormSection(
                title: 'Product Information',
                description: 'Basic details about the dental supply',
                children: [
                  AppTextField(
                    controller: _nameCtrl,
                    label: 'Product Name',
                    prefixIcon: const Icon(Icons.inventory_2_rounded),
                    validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  ),
                  AppTextField(
                    controller: _skuCtrl,
                    label: 'SKU',
                    prefixIcon: const Icon(Icons.qr_code_rounded),
                    validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  ),
                  AppTextField(
                    controller: _categoryCtrl,
                    label: 'Category',
                    prefixIcon: const Icon(Icons.category_rounded),
                    validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  ),
                  AppTextField(
                    controller: _unitTypeCtrl,
                    label: 'Unit Type',
                    prefixIcon: const Icon(Icons.straighten_rounded),
                    validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  ),
                ],
              ),

              FormSection(
                title: 'Inventory & Pricing',
                description: 'Stock levels and pricing information',
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _stockCtrl,
                          label: 'Stock Quantity',
                          prefixIcon: const Icon(Icons.numbers_rounded),
                          keyboardType: TextInputType.number,
                          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: AppTextField(
                          controller: _reorderCtrl,
                          label: 'Reorder Level',
                          prefixIcon: const Icon(Icons.warning_amber_rounded),
                          keyboardType: TextInputType.number,
                          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ),
                    ],
                  ),
                  AppTextField(
                    controller: _priceCtrl,
                    label: 'Unit Price (Minor Units)',
                    prefixIcon: const Icon(Icons.attach_money_rounded),
                    keyboardType: TextInputType.number,
                    validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  ),
                ],
              ),

              FormSection(
                title: 'Batch & Storage',
                description: 'Manufacturing and storage details',
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _batchCtrl,
                          label: 'Batch Number',
                          prefixIcon: const Icon(Icons.tag_rounded),
                          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: AppTextField(
                          controller: _expiryCtrl,
                          label: 'Expiry Date',
                          prefixIcon: const Icon(Icons.calendar_today_rounded),
                          validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                        ),
                      ),
                    ],
                  ),
                  AppTextField(
                    controller: _manufacturerCtrl,
                    label: 'Manufacturer',
                    prefixIcon: const Icon(Icons.factory_rounded),
                    validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  ),
                  AppTextField(
                    controller: _storageCtrl,
                    label: 'Storage Condition',
                    prefixIcon: const Icon(Icons.warehouse_rounded),
                    validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  ),
                ],
              ),

              const SizedBox(height: 24),
              AppButton(
                text: 'Save Supply',
                variant: AppButtonVariant.gradient,
                fullWidth: true,
                icon: Icons.save_rounded,
                onPressed: !canSave
                    ? null
                    : () async {
                  if (!_formKey.currentState!.validate()) return;
                  final expiryDate = DateFormat.yMMMd().tryParse(_expiryCtrl.text.trim()) ?? DateTime.now();
                  final updated = DentalSupply(
                    id: widget.id,
                    name: _nameCtrl.text.trim(),
                    sku: _skuCtrl.text.trim(),
                    category: _categoryCtrl.text.trim(),
                    unitType: _unitTypeCtrl.text.trim(),
                    stockQuantity: int.tryParse(_stockCtrl.text) ?? 0,
                    reorderLevel: int.tryParse(_reorderCtrl.text) ?? 0,
                    unitPriceMinor: int.tryParse(_priceCtrl.text) ?? 0,
                    batchNumber: _batchCtrl.text.trim(),
                    expiryDate: expiryDate,
                    manufacturer: _manufacturerCtrl.text.trim(),
                    storageCondition: _storageCtrl.text.trim(),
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