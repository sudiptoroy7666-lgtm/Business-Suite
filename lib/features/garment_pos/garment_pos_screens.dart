import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/generic_crud/column_spec.dart';
import '../../core/generic_crud/crud_list_screen.dart';
import '../../core/widgets/app_scaffold.dart';
import 'garment_pos_vm.dart';
import 'models/garment_models.dart';

class PosTerminalScreen extends ConsumerWidget {
  const PosTerminalScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalogAsync = ref.watch(garmentCatalogProvider);
    final cart = ref.watch(garmentCartProvider);
    final checkoutAsync = ref.watch(garmentCheckoutProvider);

    final totalMinor = cart.fold<int>(0, (sum, item) => sum + item.variant.priceMinor * item.quantity);

    return AppScaffold(
      title: 'POS Terminal',
      showBackButton: true,
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= 600) {
            return Row(
              children: [
                Expanded(
                  flex: 6,
                  child: _ProductGrid(catalogAsync: catalogAsync),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 4,
                  child: _CartPane(
                    cart: cart,
                    totalMinor: totalMinor,
                    checkoutAsync: checkoutAsync,
                  ),
                ),
              ],
            );
          }
          return Column(
            children: [
              Expanded(
                flex: 6,
                child: _ProductGrid(catalogAsync: catalogAsync),
              ),
              const SizedBox(height: 8),
              Expanded(
                flex: 4,
                child: _CartPane(
                  cart: cart,
                  totalMinor: totalMinor,
                  checkoutAsync: checkoutAsync,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ProductGrid extends StatelessWidget {
  final AsyncValue<List<GarmentProduct>> catalogAsync;

  const _ProductGrid({required this.catalogAsync});

  @override
  Widget build(BuildContext context) {
    return catalogAsync.when(
      data: (products) {
        if (products.isEmpty) {
          return const Center(
            child: Text('No products available'),
          );
        }
        return GridView.builder(
          padding: const EdgeInsets.all(12),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.75,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return Card(
              child: InkWell(
                onTap: () => _showVariantSelector(context, product),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        height: 80,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.checkroom,
                          size: 40,
                          color: Theme.of(context).colorScheme.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        product.name,
                        style: Theme.of(context).textTheme.titleSmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        product.category,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '\$${(product.basePriceMinor / 100).toStringAsFixed(2)}',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 16),
            Text('Failed to load catalog: $err'),
          ],
        ),
      ),
    );
  }

  void _showVariantSelector(BuildContext context, GarmentProduct product) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => VariantSelectorSheet(product: product),
    );
  }
}

class VariantSelectorSheet extends ConsumerWidget {
  final GarmentProduct product;

  const VariantSelectorSheet({super.key, required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DraggableScrollableSheet(
      initialChildSize: 0.5,
      minChildSize: 0.3,
      maxChildSize: 0.8,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                product.name,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: product.variants.length,
                  itemBuilder: (context, index) {
                    final variant = product.variants[index];
                    final isOutOfStock = variant.stock <= 0;
                    return Card(
                      child: ListTile(
                        enabled: !isOutOfStock,
                        leading: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              variant.size,
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.onPrimaryContainer,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        title: Text(variant.color),
                        subtitle: Text(isOutOfStock ? 'Out of Stock' : 'Stock: ${variant.stock}'),
                        trailing: Text(
                          '\$${(variant.priceMinor / 100).toStringAsFixed(2)}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        onTap: isOutOfStock
                            ? null
                            : () {
                                ref.read(garmentCartProvider.notifier).add(
                                      CartItem(
                                        product: product,
                                        variant: variant,
                                        quantity: 1,
                                      ),
                                    );
                                context.pop();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('${product.name} (${variant.size}/${variant.color}) added to cart'),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CartPane extends ConsumerWidget {
  final List<CartItem> cart;
  final int totalMinor;
  final AsyncValue<SaleOrder> checkoutAsync;

  const _CartPane({
    required this.cart,
    required this.totalMinor,
    required this.checkoutAsync,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        Expanded(
          child: cart.isEmpty
              ? const Center(
                  child: Text('Cart is empty'),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: cart.length,
                  itemBuilder: (context, index) {
                    final item = cart[index];
                    return Card(
                      child: ListTile(
                        dense: true,
                        title: Text(item.product.name),
                        subtitle: Text('${item.variant.size} / ${item.variant.color}'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove_circle_outline),
                              onPressed: () => ref.read(garmentCartProvider.notifier).decrement(item),
                            ),
                            Text('${item.quantity}'),
                            IconButton(
                              icon: const Icon(Icons.add_circle_outline),
                              onPressed: () => ref.read(garmentCartProvider.notifier).increment(item),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () => ref.read(garmentCartProvider.notifier).remove(item),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
        if (cart.isNotEmpty) ...[
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Total', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text(
                      '\$${(totalMinor / 100).toStringAsFixed(2)}',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: checkoutAsync.isLoading
                      ? const ElevatedButton(onPressed: null, child: CircularProgressIndicator())
                      : ElevatedButton.icon(
                          onPressed: () async {
                            final method = await showDialog<String>(
                              context: context,
                              builder: (context) => _PaymentMethodDialog(),
                            );
                            if (method != null && context.mounted) {
                              try {
                                await ref.read(garmentCheckoutProvider.notifier).checkout(method);
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Checkout successful!'),
                                      behavior: SnackBarBehavior.floating,
                                    ),
                                  );
                                }
                              } catch (e) {
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Checkout failed: $e'),
                                      behavior: SnackBarBehavior.floating,
                                    ),
                                  );
                                }
                              }
                            }
                          },
                          icon: const Icon(Icons.payment),
                          label: const Text('Checkout'),
                        ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _PaymentMethodDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SimpleDialog(
      title: const Text('Select Payment Method'),
      children: [
        SimpleDialogOption(
          onPressed: () => context.pop('cash'),
          child: const Text('Cash'),
        ),
        SimpleDialogOption(
          onPressed: () => context.pop('card'),
          child: const Text('Card'),
        ),
        SimpleDialogOption(
          onPressed: () => context.pop('mobile'),
          child: const Text('Mobile Payment'),
        ),
      ],
    );
  }
}

class PosSalesHistoryScreen extends ConsumerWidget {
  const PosSalesHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppScaffold(
      title: 'Sales History',
      showBackButton: true,
      child: CrudListScreen<SaleOrder>(
        provider: garmentSalesListProvider,
        title: 'Sales History',
        rowKey: (order) => order.id,
        searchable: true,
        columns: const [
          ColumnSpec('Order ID', _orderId),
          ColumnSpec('Date', _orderDate),
          ColumnSpec('Status', _status),
          ColumnSpec('Payment', _paymentMethod),
          ColumnSpec('Total', _total),
          ColumnSpec('Lines', _linesCount),
        ],
        onRowTap: (order) {},
      ),
    );
  }

  static String _orderId(SaleOrder o) => o.id;
  static String _orderDate(SaleOrder o) => DateFormat.yMMMd().add_jm().format(o.createdAtUtc);
  static String _status(SaleOrder o) => o.status;
  static String _paymentMethod(SaleOrder o) => o.paymentMethod;
  static String _total(SaleOrder o) => '\$${(o.total.amountMinor / 100).toStringAsFixed(2)}';
  static String _linesCount(SaleOrder o) => '${o.lines.length}';
}
