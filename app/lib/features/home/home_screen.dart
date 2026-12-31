import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/brand_colors.dart';
import '../../data/mock_data.dart';
import '../../state/shop_state.dart';
import '../../widgets/brand_widgets.dart';
import '../../widgets/product_card.dart';
import '../product/product_detail_screen.dart';

/// Marketplace home: branded header, search, hero, categories and a
/// featured-products rail from the ten islands.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onOpenShop});

  final VoidCallback onOpenShop;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ShopState>();
    final featured = state.products.take(6).toList();

    return OceanBackdrop(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          children: [
            Row(
              children: [
                const BrandLockup(),
                const Spacer(),
                IconButton(
                  onPressed: onOpenShop,
                  icon: const Icon(Icons.search_rounded),
                  tooltip: 'Search the islands',
                ),
              ],
            ),
            const SizedBox(height: 26),
            const Text(
              'FROM REEF\nTO REGION',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: 34,
                height: 1.08,
                color: BrandColors.sand,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Island-made pantry, wellness and handmade goods from all ten '
              'islands of Lakshadweep — one marketplace, straight to your door.',
              style: TextStyle(color: BrandColors.mist, height: 1.45),
            ),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: onOpenShop,
              child: AbsorbPointer(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search coconut oil, sea salt, island…',
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      color: BrandColors.mist,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            _HeroBanner(onPressed: onOpenShop),
            const SizedBox(height: 26),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Shop by craft',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                      color: BrandColors.sand,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: onOpenShop,
                  child: const Text('See all'),
                ),
              ],
            ),
            const SizedBox(height: 6),
            SizedBox(
              height: 42,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: MockData.categories.length - 1,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final category = MockData.categories[index + 1];
                  final selected = state.category == category;
                  return ChoiceChip(
                    label: Text(category),
                    selected: selected,
                    onSelected: (_) {
                      state.setCategory(category);
                      onOpenShop();
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 26),
            const Text(
              'Featured from the islands',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600,
                fontSize: 18,
                color: BrandColors.sand,
              ),
            ),
            const SizedBox(height: 14),
            if (state.isLoadingCatalogue)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 40),
                child: Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation(BrandColors.turquoise),
                  ),
                ),
              )
            else if (featured.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 32),
                child: Text(
                  'No products yet — the boats are still coming in.',
                  style: TextStyle(color: BrandColors.mist),
                ),
              )
            else
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: featured.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 0.72,
                ),
                itemBuilder: (context, index) {
                  final product = featured[index];
                  return ProductCard(
                    product: product,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ProductDetailScreen(product: product),
                      ),
                    ),
                  );
                },
              ),
            const SizedBox(height: 28),
            const _IslandStrip(),
          ],
        ),
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: BrandColors.oceanGradient,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: BrandColors.oceanLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'TEN ISLANDS, ONE BASKET',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 11,
              letterSpacing: 2.4,
              color: BrandColors.aqua,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Free delivery on orders over ₹499',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 20,
              color: BrandColors.sand,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Mixed-island baskets ship together, packed within 24 hours.',
            style: TextStyle(color: BrandColors.mist),
          ),
          const SizedBox(height: 16),
          ReefButton(
            label: 'Browse the islands',
            icon: Icons.arrow_forward_rounded,
            onPressed: onPressed,
          ),
        ],
      ),
    );
  }
}

class _IslandStrip extends StatelessWidget {
  const _IslandStrip();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'ONE OCEAN · TEN ISLANDS',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w600,
            fontSize: 11,
            letterSpacing: 2.4,
            color: BrandColors.turquoise,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: MockData.islands
              .map(
                (island) => Chip(
                  label: Text(island),
                  visualDensity: VisualDensity.compact,
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
