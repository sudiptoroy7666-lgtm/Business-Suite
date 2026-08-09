import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/generic_crud/column_spec.dart';
import '../../core/generic_crud/crud_list_screen.dart';
import '../../core/network/api_exception.dart';
import '../../core/rbac/permission.dart';
import '../../core/rbac/permission_guard.dart';
import '../../core/rbac/rbac_service.dart';
import '../../core/widgets/app_async_view.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_dropdown.dart';
import '../../core/widgets/money_text.dart';
import '../../core/widgets/status_chip.dart';
import '../../shared/domain/money.dart';
import 'models/pos_models.dart';
import 'pos_vm.dart';

String _formatMoney(Money money) {
  final major = money.amountMinor ~/ 100;
  final minor = (money.amountMinor % 100).abs().toString().padLeft(2, '0');
  return '${money.currency} $major.$minor';
}

String _formatUtcDate(String isoUtc) {
  try {
    final local = DateTime.parse(isoUtc).toLocal();
    return DateFormat.yMMMd().add_jm().format(local);
  } catch (_) {
    return isoUtc;
  }
}

class PosTerminalScreen extends ConsumerWidget {
  const PosTerminalScreen({super.key});

  void _openCart(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => const PosCartSheet(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(posCatalogVMProvider);
    final cartCount = ref.watch(
      posCartVMProvider.select(
        (items) => items.fold<int>(0, (sum, item) => sum + item.quantity),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('POS Terminal'),
        actions: [
          IconButton(
            onPressed: () => _openCart(context),
              icon: Stack(
                clipBehavior: Clip.none,
              children: [
                const Icon(Icons.shopping_cart_outlined),
                if (cartCount > 0)
                  Positioned(
                    right: -6,
                    top: -6,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '$cartCount',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          if (ref.watch(rbacServiceProvider).can(Permission.posSalesView))
            IconButton(
              onPressed: () => context.push('/pos/history'),
              icon: const Icon(Icons.history),
            ),
          const SizedBox(width: 8),
        ],
      ),
      body: AppAsyncView<List<PosProduct>>(
        value: products,
        onRetry: () => ref.invalidate(posCatalogVMProvider),
        data: (items) {
          if (items.isEmpty) {
            return const Center(child: Text('No POS products available.'));
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.25,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              return PosProductCard(product: items[index]);
            },
          );
        },
      ),
    );
  }
}

class PosProductCard extends ConsumerWidget {
  final PosProduct product;

  const PosProductCard({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canSell = ref.watch(rbacServiceProvider).can(Permission.posSaleCreate);
    final disabled = !canSell || product.stock <= 0;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: disabled
            ? null
            : () => ref.read(posCartVMProvider.notifier).add(product),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      product.sku,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 8),
                    MoneyText(
                      amountMinor: product.priceMinor,
                      currency: product.currency,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      product.stock <= 0
                          ? 'Out of stock'
                          : 'Stock: ${product.stock}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      disabled ? 'Unavailable' : 'Tap to add',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  Icon(
                    Icons.add_shopping_cart,
                    size: 18,
                    color: disabled ? Colors.grey : null,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PosCartSheet extends ConsumerStatefulWidget {
  const PosCartSheet({super.key});

  @override
  ConsumerState<PosCartSheet> createState() => _PosCartSheetState();
}

class _PosCartSheetState extends ConsumerState<PosCartSheet> {
  @override
  Widget build(BuildContext context) {
    final receipt = ref.watch(posReceiptVMProvider);

    if (receipt != null) {
      return PosReceiptPane(order: receipt);
    }

    final cart = ref.watch(posCartVMProvider);
    final paymentMethod = ref.watch(posPaymentMethodVMProvider);
    final checkoutState = ref.watch(posCheckoutVMProvider);
    final canSell = ref.watch(rbacServiceProvider).can(Permission.posSaleCreate);

    return Container(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.8,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(Icons.shopping_cart),
              const SizedBox(width: 8),
              Text(
                'Cart',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const Spacer(),
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (cart.isEmpty)
            const Expanded(
              child: Center(
                child: Text('Cart is empty.'),
              ),
            )
          else ...[
            Expanded(
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: cart.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final item = cart[index];

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item.product.name),
                              const SizedBox(height: 4),
                              MoneyText(
                                amountMinor: item.product.priceMinor,
                                currency: item.product.currency,
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: !canSell
                              ? null
                              : () => ref
                                  .read(posCartVMProvider.notifier)
                                  .decrement(item.product.id),
                          icon: const Icon(Icons.remove_circle_outline),
                        ),
                        Text('${item.quantity}'),
                        IconButton(
                          onPressed: !canSell
                              ? null
                              : () => ref
                                  .read(posCartVMProvider.notifier)
                                  .increment(item.product.id),
                          icon: const Icon(Icons.add_circle_outline),
                        ),
                        IconButton(
                          onPressed: !canSell
                              ? null
                              : () => ref
                                  .read(posCartVMProvider.notifier)
                                  .remove(item.product.id),
                          icon: const Icon(Icons.delete_outline),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Final totals are calculated by the server at checkout.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 12),
            AppDropdown<String>(
              label: 'Payment Method',
              value: paymentMethod,
              onChanged: !canSell
                  ? null
                  : (value) {
                      if (value == null) return;
                      ref
                          .read(posPaymentMethodVMProvider.notifier)
                          .select(value);
                    },
              items: const [
                DropdownMenuItem(value: 'cash', child: Text('Cash')),
                DropdownMenuItem(value: 'card', child: Text('Card')),
                DropdownMenuItem(value: 'bank', child: Text('Bank Transfer')),
              ],
            ),
            const SizedBox(height: 16),
            AppButton(
              text: 'Checkout',
              isLoading: checkoutState.isLoading,
              onPressed: !canSell || cart.isEmpty
                  ? null
                  : () async {
                      final result =
                          await ref.read(posCheckoutVMProvider.notifier).checkout(
                                cart,
                                paymentMethod,
                              );

                      if (!mounted) return;

                      result.fold(
                        (error) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(error.userMessage)),
                          );
                        },
                        (order) {
                          ref.read(posReceiptVMProvider.notifier).show(order);
                        },
                      );
                    },
            ),
          ],
        ],
      ),
    );
  }
}

class PosReceiptPane extends ConsumerWidget {
  final PosOrder order;

  const PosReceiptPane({
    super.key,
    required this.order,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.all(16),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.8,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Receipt',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          Expanded(
            child: SingleChildScrollView(
              child: PosReceiptContent(order: order),
            ),
          ),
          const SizedBox(height: 16),
          AppButton(
            text: 'Close',
            onPressed: () {
              ref.read(posReceiptVMProvider.notifier).clear();
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}

class PosReceiptContent extends StatelessWidget {
  final PosOrder order;

  const PosReceiptContent({
    super.key,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Order ID: ${order.id}'),
        const SizedBox(height: 4),
        Text('Date: ${_formatUtcDate(order.createdAtUtc)}'),
        const SizedBox(height: 4),
        Text('Payment: ${order.paymentMethod.toUpperCase()}'),
        const SizedBox(height: 8),
        StatusChip(
          status: order.status,
          color: order.status == 'completed' ? Colors.green : Colors.orange,
        ),
        const Divider(height: 24),
        ...order.lines.map(
          (line) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text('${line.quantity} x ${line.productName}'),
                ),
                MoneyText(
                  amountMinor: line.lineTotalMinor,
                  currency: order.total.currency,
                ),
              ],
            ),
          ),
        ),
        const Divider(height: 24),
        Row(
          children: [
            const Expanded(
              child: Text(
                'Total',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            MoneyText(
              amountMinor: order.total.amountMinor,
              currency: order.total.currency,
            ),
          ],
        ),
      ],
    );
  }
}

Future<void> showPosReceiptDialog(
  BuildContext context,
  PosOrder order,
) {
  return showDialog(
    context: context,
    builder: (dialogContext) {
      return Dialog(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Flexible(
                child: SingleChildScrollView(
                  child: PosReceiptContent(order: order),
                ),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: const Text('Close'),
              ),
            ],
          ),
        ),
      );
    },
  );
}

class PosSalesHistoryScreen extends ConsumerWidget {
  const PosSalesHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CrudListScreen<PosOrder>(
      provider: posSalesListProvider,
      title: 'Sales History',
      rowKey: (order) => order.id,
      searchable: true,
      onCreate: null,
      columns: [
        ColumnSpec('Order', (order) {
          if (order.id.length <= 8) return order.id;
          return '${order.id.substring(0, 8)}...';
        }),
        ColumnSpec('Date', (order) => _formatUtcDate(order.createdAtUtc)),
        ColumnSpec('Payment', (order) => order.paymentMethod.toUpperCase()),
        ColumnSpec('Status', (order) => order.status),
        ColumnSpec('Total', (order) => _formatMoney(order.total)),
      ],
      onRowTap: (order) {
        showPosReceiptDialog(context, order);
      },
    );
  }
}
