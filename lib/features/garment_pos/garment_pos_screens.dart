// lib/features/garment_pos/garment_pos_screens.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/generic_crud/column_spec.dart';
import '../../core/generic_crud/crud_list_screen.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/money_text.dart';
import '../../core/widgets/status_chip.dart';
import '../../app/theme.dart';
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Scaffold(
      backgroundColor: isDark ? AppTheme.slate950 : AppTheme.slate50,
      body: SafeArea(
        child: isMobile
            ? _buildMobileLayout(context, ref, catalogAsync, cart, totalMinor, checkoutAsync)
            : _buildDesktopLayout(context, ref, catalogAsync, cart, totalMinor, checkoutAsync),
      ),
    );
  }

  Widget _buildMobileLayout(
      BuildContext context,
      WidgetRef ref,
      AsyncValue<List<GarmentProduct>> catalogAsync,
      List<CartItem> cart,
      int totalMinor,
      AsyncValue<SaleOrder?> checkoutAsync,
      ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        // Header
        _PosHeader(
          cartCount: cart.length,
          onCartTap: () => _showCartSheet(context, ref, cart, totalMinor, checkoutAsync),
        ),

        // Product Grid
        Expanded(
          child: _ProductGrid(catalogAsync: catalogAsync),
        ),
      ],
    );
  }

  Widget _buildDesktopLayout(
      BuildContext context,
      WidgetRef ref,
      AsyncValue<List<GarmentProduct>> catalogAsync,
      List<CartItem> cart,
      int totalMinor,
      AsyncValue<SaleOrder?> checkoutAsync,
      ) {
    return Row(
      children: [
        // Left: Product Grid
        Expanded(
          flex: 3,
          child: Column(
            children: [
              _PosHeader(cartCount: cart.length, onCartTap: null),
              Expanded(child: _ProductGrid(catalogAsync: catalogAsync)),
            ],
          ),
        ),
        // Right: Cart Panel
        Expanded(
          flex: 1,
          child: _CartPanel(
            cart: cart,
            totalMinor: totalMinor,
            checkoutAsync: checkoutAsync,
            ref: ref,
          ),
        ),
      ],
    );
  }

  void _showCartSheet(
      BuildContext context,
      WidgetRef ref,
      List<CartItem> cart,
      int totalMinor,
      AsyncValue<SaleOrder?> checkoutAsync,
      ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        minChildSize: 0.4,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) => Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            border: Border.all(color: AppTheme.slate200),
          ),
          child: Column(
            children: [
              // Handle
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppTheme.slate300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Expanded(
                child: _CartContent(
                  cart: cart,
                  totalMinor: totalMinor,
                  checkoutAsync: checkoutAsync,
                  ref: ref,
                  scrollController: scrollController,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── POS Header ───
class _PosHeader extends StatelessWidget {
  final int cartCount;
  final VoidCallback? onCartTap;

  const _PosHeader({required this.cartCount, this.onCartTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.slate900 : Colors.white,
        border: Border(
          bottom: BorderSide(color: isDark ? AppTheme.slate800 : AppTheme.slate200),
        ),
      ),
      child: Row(
        children: [
          // Back Button
          Container(
            decoration: BoxDecoration(
              color: isDark ? AppTheme.slate800 : AppTheme.slate50,
              borderRadius: BorderRadius.circular(10),
            ),
            child: IconButton(
              icon: Icon(Icons.arrow_back_ios_new_rounded, size: 18, color: isDark ? Colors.white : AppTheme.slate900),
              onPressed: () => context.pop(),
            ),
          ),
          const SizedBox(width: 16),

          // Title
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'POS Terminal',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  'Garment Sales',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.slate400,
                  ),
                ),
              ],
            ),
          ),

          // Cart Button
          if (onCartTap != null)
            Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    gradient: cartCount > 0 ? AppTheme.primaryGradient : null,
                    color: cartCount > 0 ? null : (isDark ? AppTheme.slate800 : AppTheme.slate100),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: cartCount > 0 ? AppShadows.glow(AppTheme.primary) : [],
                  ),
                  child: IconButton(
                    icon: Icon(
                      Icons.shopping_bag_rounded,
                      color: cartCount > 0 ? Colors.white : (isDark ? Colors.white : AppTheme.slate900),
                    ),
                    onPressed: onCartTap,
                  ),
                ),
                if (cartCount > 0)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: AppTheme.error,
                        shape: BoxShape.circle,
                        border: Border.all(color: isDark ? AppTheme.slate900 : Colors.white, width: 2),
                      ),
                      child: Text(
                        '$cartCount',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

// ─── Product Grid ───
class _ProductGrid extends StatelessWidget {
  final AsyncValue<List<GarmentProduct>> catalogAsync;

  const _ProductGrid({required this.catalogAsync});

  @override
  Widget build(BuildContext context) {
    return catalogAsync.when(
      data: (products) {
        if (products.isEmpty) {
          return const Center(child: Text('No products available'));
        }
        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: MediaQuery.of(context).size.width < 600 ? 2 : 3,
            childAspectRatio: 0.75,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return _ProductCard(product: product)
                .animate(delay: (index * 50).ms)
                .fadeIn(duration: 300.ms)
                .slideY(begin: 0.1, duration: 300.ms, curve: Curves.easeOutCubic);
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline_rounded, size: 48, color: AppTheme.error),
            const SizedBox(height: 16),
            Text('Failed to load catalog: $err'),
          ],
        ),
      ),
    );
  }
}

class _ProductCard extends ConsumerWidget {
  final GarmentProduct product;

  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppTheme.slate900 : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? AppTheme.slate800 : AppTheme.slate200),
        boxShadow: AppShadows.sm,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _showVariantSelector(context, product),
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Image Placeholder
                Container(
                  width: double.infinity,
                  height: 70,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppTheme.primary.withOpacity(0.1),
                        AppTheme.accent.withOpacity(0.05),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.checkroom_rounded,
                    size: 32,
                    color: AppTheme.primary,
                  ),
                ),
                const SizedBox(height: 10),

                // Product Name
                Text(
                  product.name,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),

                // Category
                Text(
                  product.category,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.slate400,
                    fontSize: 12,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const Spacer(),

                // Price
                Text(
                  '\$${(product.basePriceMinor / 100).toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppTheme.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showVariantSelector(BuildContext context, GarmentProduct product) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _VariantSelectorSheet(product: product),
    );
  }
}

// ─── Variant Selector ───
class _VariantSelectorSheet extends ConsumerWidget {
  final GarmentProduct product;

  const _VariantSelectorSheet({required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return DraggableScrollableSheet(
      initialChildSize: 0.5,
      minChildSize: 0.3,
      maxChildSize: 0.8,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            border: Border.all(color: isDark ? AppTheme.slate800 : AppTheme.slate200),
          ),
          child: Column(
            children: [
              // Handle
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppTheme.slate300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        gradient: AppTheme.primaryGradient,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.checkroom_rounded, color: Colors.white, size: 24),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.name,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'Select variant',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppTheme.slate400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () => context.pop(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Variants List
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: product.variants.length,
                  itemBuilder: (context, index) {
                    final variant = product.variants[index];
                    final isOutOfStock = variant.stock <= 0;

                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: isDark ? AppTheme.slate900 : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: isDark ? AppTheme.slate800 : AppTheme.slate200),
                      ),
                      child: ListTile(
                        enabled: !isOutOfStock,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        leading: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            gradient: isOutOfStock ? null : AppTheme.primaryGradient,
                            color: isOutOfStock ? AppTheme.slate300 : null,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: Text(
                              variant.size,
                              style: TextStyle(
                                color: isOutOfStock ? AppTheme.slate500 : Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        title: Text(variant.color, style: const TextStyle(fontWeight: FontWeight.w600)),
                        subtitle: Text(
                          isOutOfStock ? 'Out of Stock' : 'Stock: ${variant.stock}',
                          style: TextStyle(
                            color: isOutOfStock ? AppTheme.error : AppTheme.slate400,
                            fontSize: 12,
                          ),
                        ),
                        trailing: Text(
                          '\$${(variant.priceMinor / 100).toStringAsFixed(2)}',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        onTap: isOutOfStock
                            ? null
                            : () {
                          ref.read(garmentCartProvider.notifier).add(
                            CartItem(product: product, variant: variant, quantity: 1),
                          );
                          context.pop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${product.name} (${variant.size}/${variant.color}) added'),
                              behavior: SnackBarBehavior.floating,
                              backgroundColor: AppTheme.success,
                            ),
                          );
                        },
                      ),
                    ).animate(delay: (index * 30).ms).fadeIn(duration: 200.ms).slideX(begin: -0.05);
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

// ─── Cart Panel (Desktop) ───
class _CartPanel extends ConsumerWidget {
  final List<CartItem> cart;
  final int totalMinor;
  final AsyncValue<SaleOrder?> checkoutAsync;
  final WidgetRef ref;

  const _CartPanel({
    required this.cart,
    required this.totalMinor,
    required this.checkoutAsync,
    required this.ref,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppTheme.slate900 : Colors.white,
        border: Border(
          left: BorderSide(color: isDark ? AppTheme.slate800 : AppTheme.slate200),
        ),
      ),
      child: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                const Icon(Icons.shopping_bag_rounded, color: AppTheme.primary),
                const SizedBox(width: 12),
                Text(
                  'Cart (${cart.length})',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                if (cart.isNotEmpty)
                  TextButton(
                    onPressed: () => ref.read(garmentCartProvider.notifier).clear(),
                    child: Text(
                      'Clear',
                      style: TextStyle(color: AppTheme.error, fontSize: 12),
                    ),
                  ),
              ],
            ),
          ),
          const Divider(height: 1),

          // Cart Items
          Expanded(
            child: cart.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_cart_outlined, size: 48, color: AppTheme.slate300),
                  const SizedBox(height: 12),
                  Text(
                    'Cart is empty',
                    style: TextStyle(color: AppTheme.slate400),
                  ),
                ],
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: cart.length,
              itemBuilder: (context, index) {
                final item = cart[index];
                return _CartItemTile(item: item);
              },
            ),
          ),

          // Footer
          if (cart.isNotEmpty) ...[
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Total', style: Theme.of(context).textTheme.titleMedium),
                      Text(
                        '\$${(totalMinor / 100).toStringAsFixed(2)}',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: AppTheme.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  AppButton(
                    text: 'Checkout',
                    variant: AppButtonVariant.gradient,
                    fullWidth: true,
                    icon: Icons.payment_rounded,
                    isLoading: checkoutAsync.isLoading,
                    onPressed: () => _handleCheckout(context),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _handleCheckout(BuildContext context) async {
    final method = await showDialog<String>(
      context: context,
      builder: (context) => _PaymentMethodDialog(),
    );
    if (method != null && context.mounted) {
      try {
        await ref.read(garmentCheckoutProvider.notifier).checkout(method);
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Checkout successful!'),
              behavior: SnackBarBehavior.floating,
              backgroundColor: AppTheme.success,
            ),
          );
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Checkout failed: $e'),
              behavior: SnackBarBehavior.floating,
              backgroundColor: AppTheme.error,
            ),
          );
        }
      }
    }
  }
}

// ─── Cart Item Tile ───
class _CartItemTile extends ConsumerWidget {
  final CartItem item;

  const _CartItemTile({required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.slate800 : AppTheme.slate50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          // Size Badge
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                item.variant.size,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12),
              ),
            ),
          ),
          const SizedBox(width: 12),

          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.product.name,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  '${item.variant.color} • \$${(item.variant.priceMinor / 100).toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.slate400,
                  ),
                ),
              ],
            ),
          ),

          // Quantity Controls
          Row(
            children: [
              _QuantityButton(
                icon: Icons.remove_rounded,
                onTap: () => ref.read(garmentCartProvider.notifier).decrement(item),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  '${item.quantity}',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              _QuantityButton(
                icon: Icons.add_rounded,
                onTap: () => ref.read(garmentCartProvider.notifier).increment(item),
              ),
            ],
          ),

          const SizedBox(width: 8),

          // Delete
          IconButton(
            icon: Icon(Icons.delete_outline_rounded, size: 18, color: AppTheme.error),
            onPressed: () => ref.read(garmentCartProvider.notifier).remove(item),
          ),
        ],
      ),
    );
  }
}

class _QuantityButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _QuantityButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: isDark ? AppTheme.slate700 : AppTheme.slate200,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(icon, size: 16, color: isDark ? Colors.white : AppTheme.slate900),
      ),
    );
  }
}

// ─── Cart Content (Mobile Bottom Sheet) ───
class _CartContent extends ConsumerWidget {
  final List<CartItem> cart;
  final int totalMinor;
  final AsyncValue<SaleOrder?> checkoutAsync;
  final WidgetRef ref;
  final ScrollController scrollController;

  const _CartContent({
    required this.cart,
    required this.totalMinor,
    required this.checkoutAsync,
    required this.ref,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Row(
            children: [
              Text(
                'Cart (${cart.length})',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              if (cart.isNotEmpty)
                TextButton(
                  onPressed: () => ref.read(garmentCartProvider.notifier).clear(),
                  child: Text('Clear', style: TextStyle(color: AppTheme.error, fontSize: 12)),
                ),
            ],
          ),
        ),

        // Items
        Expanded(
          child: cart.isEmpty
              ? const Center(child: Text('Cart is empty'))
              : ListView.builder(
            controller: scrollController,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: cart.length,
            itemBuilder: (context, index) => _CartItemTile(item: cart[index]),
          ),
        ),

        // Footer
        if (cart.isNotEmpty) ...[
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: AppTheme.slate200)),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total', style: Theme.of(context).textTheme.titleMedium),
                    Text(
                      '\$${(totalMinor / 100).toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: AppTheme.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                AppButton(
                  text: 'Checkout',
                  variant: AppButtonVariant.gradient,
                  fullWidth: true,
                  icon: Icons.payment_rounded,
                  isLoading: checkoutAsync.isLoading,
                  onPressed: () => _handleCheckout(context),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  void _handleCheckout(BuildContext context) async {
    final method = await showDialog<String>(
      context: context,
      builder: (context) => _PaymentMethodDialog(),
    );
    if (method != null && context.mounted) {
      try {
        await ref.read(garmentCheckoutProvider.notifier).checkout(method);
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Checkout successful!'),
              behavior: SnackBarBehavior.floating,
              backgroundColor: AppTheme.success,
            ),
          );
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Checkout failed: $e'),
              behavior: SnackBarBehavior.floating,
              backgroundColor: AppTheme.error,
            ),
          );
        }
      }
    }
  }
}

// ─── Payment Method Dialog ───
class _PaymentMethodDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Dialog(
      backgroundColor: isDark ? AppTheme.slate900 : Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select Payment Method',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 24),
            _PaymentOption(
              icon: Icons.payments_rounded,
              label: 'Cash',
              onTap: () => context.pop('cash'),
            ),
            const SizedBox(height: 12),
            _PaymentOption(
              icon: Icons.credit_card_rounded,
              label: 'Card',
              onTap: () => context.pop('card'),
            ),
            const SizedBox(height: 12),
            _PaymentOption(
              icon: Icons.phone_android_rounded,
              label: 'Mobile Payment',
              onTap: () => context.pop('mobile'),
            ),
          ],
        ),
      ),
    );
  }
}

class _PaymentOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _PaymentOption({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? AppTheme.slate800 : AppTheme.slate50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isDark ? AppTheme.slate700 : AppTheme.slate200),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppTheme.primary, size: 24),
            const SizedBox(width: 16),
            Text(
              label,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            Icon(Icons.chevron_right_rounded, color: AppTheme.slate400),
          ],
        ),
      ),
    );
  }
}

// ─── Sales History Screen ───
class PosSalesHistoryScreen extends ConsumerWidget {
  const PosSalesHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CrudListScreen<SaleOrder>(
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

    );
  }

  static String _orderId(SaleOrder o) => o.id;
  static String _orderDate(SaleOrder o) => DateFormat.yMMMd().add_jm().format(o.createdAtUtc);
  static String _status(SaleOrder o) => o.status;
  static String _paymentMethod(SaleOrder o) => o.paymentMethod;
  static String _total(SaleOrder o) => '\$${(o.total.amountMinor / 100).toStringAsFixed(2)}';
  static String _linesCount(SaleOrder o) => '${o.lines.length}';
}