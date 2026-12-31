import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/brand_colors.dart';
import '../../data/mock_data.dart';
import '../../state/shop_state.dart';
import '../../widgets/product_card.dart';
import '../product/product_detail_screen.dart';

/// Full catalogue with live search, category chips and island filter.
class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ShopState>();
    final visible = state.visibleProducts;

    return Scaffold(
      backgroundColor: BrandColors.abyss,
      appBar: AppBar(title: const Text('Shop the islands')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
            child: TextField(
              onChanged: state.setQuery,
              decoration: const InputDecoration(
                hintText: 'Search products, islands, crafts…',
                prefixIcon: Icon(Icons.search_rounded, color: BrandColors.mist),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 42,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: MockData.categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = MockData.categories[index];
                return ChoiceChip(
                  label: Text(category),
                  selected: state.category == category,
                  onSelected: (_) => state.setCategory(category),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                const Icon(
                  Icons.location_on_rounded,
                  size: 16,
                  color: BrandColors.turquoise,
                ),
                const SizedBox(width: 6),
                DropdownButton<String>(
                  value: state.islandFilter,
                  dropdownColor: BrandColors.deepOcean,
                  underline: const SizedBox.shrink(),
                  style: const TextStyle(color: BrandColors.sand),
                  items: [
                    const DropdownMenuItem(
                      value: 'All islands',
                      child: Text('All ten islands'),
                    ),
                    ...MockData.islands.map(
                      (island) => DropdownMenuItem(
                        value: island,
                        child: Text(island),
                      ),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) state.setIslandFilter(value);
                  },
                ),
                const Spacer(),
                Text(
                  '${visible.length} items',
                  style: const TextStyle(color: BrandColors.mist),
                ),
              ],
            ),
          ),
          Expanded(
            child: visible.isEmpty
                ? _EmptyState(state: state)
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                    itemCount: visible.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 14,
                      crossAxisSpacing: 14,
                      childAspectRatio: 0.72,
                    ),
                    itemBuilder: (context, index) {
                      final product = visible[index];
                      return ProductCard(
                        product: product,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) =>
                                ProductDetailScreen(product: product),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.state});

  final ShopState state;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.waves_rounded, size: 56, color: BrandColors.aqua),
            const SizedBox(height: 16),
            const Text(
              'Nothing washed up here',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600,
                fontSize: 18,
                color: BrandColors.sand,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Try a different search, category or island.',
              textAlign: TextAlign.center,
              style: TextStyle(color: BrandColors.mist),
            ),
            const SizedBox(height: 20),
            OutlinedButton(
              onPressed: () {
                state.setQuery('');
                state.setCategory('All');
                state.setIslandFilter('All islands');
              },
              child: const Text('Clear filters'),
            ),
          ],
        ),
      ),
    );
  }
}
