import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/brand_colors.dart';
import '../../state/shop_state.dart';
import '../../widgets/brand_widgets.dart';
import 'checkout_screen.dart';

/// Basket with quantity steppers, delivery logic and order summary.
class CartScreen extends StatelessWidget {
  const CartScreen({super.key, required this.onBrowse});

  final VoidCallback onBrowse;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ShopState>();
    final items = state.cartItems;

    return Scaffold(
      backgroundColor: BrandColors.abyss,
      appBar: AppBar(title: const Text('Your basket')),
      body: items.isEmpty
          ? _EmptyCart(onBrowse: onBrowse)
          : Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final item = items[index];
                      final product = item.product;
                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(14),
                                child: Image.asset(
                                  product.imageAsset,
                                  width: 64,
                                  height: 64,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) => const ColoredBox(
                                    color: BrandColors.ocean,
                                    child: SizedBox(
                                      width: 64,
                                      height: 64,
                                      child: Icon(
                                        Icons.waves,
                                        color: BrandColors.aqua,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w600,
                                        color: BrandColors.sand,
                                      ),
                                    ),
                                    Text(
                                      '${product.island} · ${product.unit}',
                                      style: const TextStyle(
                                        color: BrandColors.mist,
                                        fontSize: 12,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        _Stepper(
                                          onMinus: () =>
                                              state.decrement(product),
                                          onPlus: () =>
                                              state.addToCart(product),
                                          quantity: item.quantity,
                                        ),
                                        const Spacer(),
                                        Text(
                                          '₹${item.lineTotal.toStringAsFixed(0)}',
                                          style: const TextStyle(
                                            fontFamily: 'Poppins',
                                            fontWeight: FontWeight.w700,
                                            color: BrandColors.sand,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: () =>
                                    state.removeFromCart(product.id),
                                icon: const Icon(
                                  Icons.delete_outline_rounded,
                                  color: BrandColors.mist,
                                ),
                                tooltip: 'Remove',
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                  decoration: const BoxDecoration(
                    color: BrandColors.deepOcean,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(24)),
                  ),
                  child: Column(
                    children: [
                      _SummaryRow(
                        label: 'Subtotal',
                        value: '₹${state.cartSubtotal.toStringAsFixed(0)}',
                      ),
                      _SummaryRow(
                        label: state.deliveryFee == 0
                            ? 'Delivery (free over ₹499)'
                            : 'Delivery',
                        value: state.deliveryFee == 0
                            ? 'Free'
                            : '₹${state.deliveryFee.toStringAsFixed(0)}',
                      ),
                      const Divider(height: 24),
                      _SummaryRow(
                        label: 'Total',
                        value: '₹${state.cartTotal.toStringAsFixed(0)}',
                        bold: true,
                      ),
                      const SizedBox(height: 16),
                      ReefButton(
                        label: 'Checkout · ₹${state.cartTotal.toStringAsFixed(0)}',
                        icon: Icons.arrow_forward_rounded,
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const CheckoutScreen(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

class _Stepper extends StatelessWidget {
  const _Stepper({
    required this.onMinus,
    required this.onPlus,
    required this.quantity,
  });

  final VoidCallback onMinus;
  final VoidCallback onPlus;
  final int quantity;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: BrandColors.oceanLight),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            constraints: const BoxConstraints(),
            padding: const EdgeInsets.all(6),
            onPressed: onMinus,
            icon: const Icon(Icons.remove, size: 16),
          ),
          Text(
            '$quantity',
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w700,
              color: BrandColors.sand,
            ),
          ),
          IconButton(
            constraints: const BoxConstraints(),
            padding: const EdgeInsets.all(6),
            onPressed: onPlus,
            icon: const Icon(Icons.add, size: 16),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.bold = false,
  });

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(
              color: bold ? BrandColors.sand : BrandColors.mist,
              fontWeight: bold ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
              color: bold ? BrandColors.sand : BrandColors.sand,
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart({required this.onBrowse});

  final VoidCallback onBrowse;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/branding/mark.png',
              width: 84,
              height: 84,
            ),
            const SizedBox(height: 20),
            const Text(
              'Your basket is empty',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600,
                fontSize: 20,
                color: BrandColors.sand,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Fill it with island-made goods from across the lagoon.',
              textAlign: TextAlign.center,
              style: TextStyle(color: BrandColors.mist),
            ),
            const SizedBox(height: 22),
            ReefButton(
              label: 'Browse the islands',
              icon: Icons.waves_rounded,
              onPressed: onBrowse,
            ),
          ],
        ),
      ),
    );
  }
}
