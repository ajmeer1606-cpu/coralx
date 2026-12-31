import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/brand_colors.dart';
import '../../data/models/product.dart';
import '../../state/shop_state.dart';

/// Product page: large image, maker story, quantity-aware add to basket.
class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ShopState>();
    final qty = state.quantityOf(product.id);
    final text = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: BrandColors.abyss,
      appBar: AppBar(
        title: Text(product.island),
        actions: [
          IconButton(
            onPressed: () => state.toggleFavourite(product.id),
            icon: Icon(
              state.isFavourite(product.id)
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: state.isFavourite(product.id)
                  ? BrandColors.coral
                  : BrandColors.sand,
            ),
            tooltip: 'Save to favourites',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: AspectRatio(
              aspectRatio: 4 / 3,
              child: Image.asset(
                product.imageAsset,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const ColoredBox(
                  color: BrandColors.ocean,
                  child: Icon(Icons.waves, color: BrandColors.aqua, size: 64),
                ),
              ),
            ),
          ),
          const SizedBox(height: 22),
          Text(
            product.island.toUpperCase(),
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 11,
              letterSpacing: 2.4,
              color: BrandColors.turquoise,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            product.name,
            style: text.headlineMedium?.copyWith(color: BrandColors.sand),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(
                Icons.star_rounded,
                size: 18,
                color: BrandColors.coralLight,
              ),
              const SizedBox(width: 4),
              Text(
                '${product.rating.toStringAsFixed(1)} · ${product.reviews} reviews',
                style: const TextStyle(color: BrandColors.mist),
              ),
              const SizedBox(width: 12),
              const Icon(
                Icons.storefront_rounded,
                size: 16,
                color: BrandColors.mist,
              ),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  product.seller,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: BrandColors.mist),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(product.description, style: const TextStyle(height: 1.5)),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            children: [
              _MetaChip(
                icon: Icons.inventory_2_rounded,
                label: product.unit,
              ),
              _MetaChip(
                icon: Icons.category_rounded,
                label: product.category,
              ),
              _MetaChip(
                icon: Icons.local_shipping_rounded,
                label: product.price >= 150
                    ? 'Ships in 24 h'
                    : 'Ships in 48 h',
              ),
            ],
          ),
          const SizedBox(height: 28),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.formattedPrice,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w700,
                      fontSize: 26,
                      color: BrandColors.sand,
                    ),
                  ),
                  Text(
                    'per ${product.unit}',
                    style: const TextStyle(color: BrandColors.mist),
                  ),
                ],
              ),
              const Spacer(),
              if (qty > 0)
                Container(
                  decoration: BoxDecoration(
                    color: BrandColors.deepOcean,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: BrandColors.oceanLight),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () => state.decrement(product),
                        icon: const Icon(Icons.remove, size: 18),
                      ),
                      Text(
                        '$qty',
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w700,
                          color: BrandColors.sand,
                        ),
                      ),
                      IconButton(
                        onPressed: () => state.addToCart(product),
                        icon: const Icon(Icons.add, size: 18),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: () {
              if (qty == 0) state.addToCart(product);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${product.name} is in your basket.'),
                ),
              );
            },
            icon: const Icon(Icons.shopping_basket_rounded, size: 18),
            label: Text(qty == 0 ? 'Add to basket' : 'Added — add another'),
          ),
        ],
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 16, color: BrandColors.turquoise),
      label: Text(label),
      visualDensity: VisualDensity.compact,
    );
  }
}
