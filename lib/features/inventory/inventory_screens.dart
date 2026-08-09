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
import 'inventory_vm.dart';
import 'models/product.dart';

class ProductsListScreen extends ConsumerWidget {
  const ProductsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canCreate =
        ref.watch(rbacServiceProvider).can(Permission.inventoryProductCreate);

    return CrudListScreen<Product>(
      provider: productsListProvider,
      title: 'Inventory Products',
      rowKey: (p) => p.id,
      searchable: true,
      columns: [
        ColumnSpec('Name', _productName),
        ColumnSpec('SKU', _productSku),
        ColumnSpec('Stock', _productStock),
        ColumnSpec('Price', _productPrice),
      ],
      onRowTap: (p) => context.push('/inventory/products/${p.id}'),
      onCreate: canCreate ? () => context.push('/inventory/products/new') : null,
    );
  }

  static String _productName(Product p) => p.name;
  static String _productSku(Product p) => p.sku;
  static String _productStock(Product p) => p.stock.toString();
  static String _productPrice(Product p) => '\$${(p.priceMinor / 100).toStringAsFixed(2)}';
}

class ProductFormScreen extends ConsumerStatefulWidget {
  final String id;

  const ProductFormScreen({
    super.key,
    required this.id,
  });

  @override
  ConsumerState<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends ConsumerState<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _skuController;
  late final TextEditingController _stockController;
  late final TextEditingController _priceController;

  bool _initialized = false;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController();
    _skuController = TextEditingController();
    _stockController = TextEditingController();
    _priceController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _skuController.dispose();
    _stockController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _initializeIfNeeded(Product? item) {
    if (_initialized || item == null) return;

    _nameController.text = item.name;
    _skuController.text = item.sku;
    _stockController.text = item.stock.toString();
    _priceController.text = item.priceMinor.toString();

    _initialized = true;
  }

  @override
  Widget build(BuildContext context) {
    final requiredPermission = widget.id.isEmpty
        ? Permission.inventoryProductCreate
        : Permission.inventoryProductEdit;

    final canSave = ref.watch(rbacServiceProvider).can(requiredPermission);

    return CrudFormScreen<Product>(
      provider: productFormProvider,
      id: widget.id,
      title: widget.id.isEmpty ? 'New Product' : 'Edit Product',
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
                  controller: _skuController,
                  label: 'SKU',
                  validator: (value) => value == null || value.isEmpty
                      ? 'SKU is required'
                      : null,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  controller: _stockController,
                  label: 'Stock',
                  keyboardType: TextInputType.number,
                  validator: (value) => value == null || value.isEmpty
                      ? 'Stock is required'
                      : null,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  controller: _priceController,
                  label: 'Price (cents)',
                  keyboardType: TextInputType.number,
                  validator: (value) => value == null || value.isEmpty
                      ? 'Price is required'
                      : null,
                ),
                const SizedBox(height: 32),
                AppButton(
                  text: 'Save Product',
                  onPressed: !canSave
                      ? null
                      : () async {
                          if (!_formKey.currentState!.validate()) return;

                          final updatedProduct = Product(
                            id: widget.id,
                            name: _nameController.text.trim(),
                            sku: _skuController.text.trim(),
                            stock: int.tryParse(_stockController.text.trim()) ?? 0,
                            priceMinor:
                                int.tryParse(_priceController.text.trim()) ?? 0,
                          );

                          final Result<Product, AppException> result =
                              await onSubmit(updatedProduct);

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
