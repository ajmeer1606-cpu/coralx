import 'package:coralx/data/mock_data.dart';
import 'package:coralx/state/shop_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ShopState catalogue filters', () {
    test('filters by category, island and query', () {
      final state = ShopState()..setProducts(MockData.products);

      state.setCategory('Seafood');
      expect(state.visibleProducts.every((p) => p.category == 'Seafood'), isTrue);

      state.setCategory('All');
      state.setIslandFilter('Agatti');
      expect(state.visibleProducts.length, 1);
      expect(state.visibleProducts.single.island, 'Agatti');

      state.setIslandFilter('All islands');
      state.setQuery('coconut');
      expect(
        state.visibleProducts.every(
          (p) => p.name.toLowerCase().contains('coconut'),
        ),
        isTrue,
      );
    });
  });

  group('ShopState cart', () {
    test('totals honour the free-delivery threshold', () {
      final state = ShopState()..setProducts(MockData.products);
      final oil = MockData.products.first;

      state.addToCart(oil);
      expect(state.cartCount, 1);
      expect(state.deliveryFee, 49);
      expect(state.cartTotal, state.cartSubtotal + 49);

      state.addToCart(oil);
      expect(state.quantityOf(oil.id), 2);
      expect(state.deliveryFee, 0);

      state.decrement(oil);
      state.decrement(oil);
      expect(state.cartCount, 0);
      expect(state.cartTotal, 0);
    });
  });
}
