import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/brand_colors.dart';
import '../data/models/product.dart';
import '../state/shop_state.dart';

/// Catalogue tile: product photo, island, rating, price and quick add.
class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, required this.onTap});

  final Product product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ShopState>();
    final qty = state.quantityOf(product.id);
    final favourite = state.isFavourite(product.id);
    final text = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    product.imageAsset,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const ColoredBox(
                      color: BrandColors.ocean,
                      child: Icon(Icons.waves, color: BrandColors.aqua, size: 40),
                    ),
                  ),
                  if (product.badge != null)
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          gradient: BrandColors.reefGradient,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          product.badge!,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: BrandColors.abyss,
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                    top: 6,
                    right: 6,
                    child: IconButton(
                      onPressed: () => state.toggleFavourite(product.id),
                      icon: Icon(
                        favourite ? Icons.favorite : Icons.favorite_border,
                        color:
                            favourite ? BrandColors.coral : BrandColors.sand,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.island.toUpperCase(),
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.6,
                      color: BrandColors.turquoise,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.titleSmall?.copyWith(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      color: BrandColors.sand,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        size: 14,
                        color: BrandColors.coralLight,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        '${product.rating.toStringAsFixed(1)} '
                        '(${product.reviews})',
                        style: text.bodySmall?.copyWith(
                          color: BrandColors.mist,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          product.formattedPrice,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                            color: BrandColors.sand,
                          ),
                        ),
                      ),
                      if (qty == 0)
                        FilledButton(
                          onPressed: () => state.addToCart(product),
                          style: FilledButton.styleFrom(
                            minimumSize: const Size(40, 36),
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(999),
                            ),
                            textStyle: const TextStyle(fontSize: 13),
                          ),
                          child: const Text('Add'),
                        )
                      else
                        Container(
                          decoration: BoxDecoration(
                            color: BrandColors.turquoise,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                constraints: const BoxConstraints(),
                                padding: const EdgeInsets.all(7),
                                onPressed: () => state.decrement(product),
                                icon: const Icon(
                                  Icons.remove,
                                  size: 16,
                                  color: BrandColors.abyss,
                                ),
                              ),
                              Text(
                                '$qty',
                                style: const TextStyle(
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w700,
                                  color: BrandColors.abyss,
                                ),
                              ),
                              IconButton(
                                constraints: const BoxConstraints(),
                                padding: const EdgeInsets.all(7),
                                onPressed: () => state.addToCart(product),
                                icon: const Icon(
                                  Icons.add,
                                  size: 16,
                                  color: BrandColors.abyss,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
