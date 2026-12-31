import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/brand_theme.dart';
import 'data/repositories/product_repository.dart';
import 'features/account/account_screen.dart';
import 'features/cart/cart_screen.dart';
import 'features/home/home_screen.dart';
import 'features/shop/shop_screen.dart';
import 'features/splash/splash_screen.dart';
import 'state/shop_state.dart';

/// CoralX root widget: branded splash → marketplace shell with bottom
/// navigation (Home · Shop · Basket · Account).
class CoralXApp extends StatefulWidget {
  const CoralXApp({super.key});

  @override
  State<CoralXApp> createState() => _CoralXAppState();
}

class _CoralXAppState extends State<CoralXApp> {
  bool _bootstrapped = false;

  @override
  void initState() {
    super.initState();
    _loadCatalogue();
  }

  Future<void> _loadCatalogue() async {
    final products = await ProductRepository().fetchProducts();
    if (!mounted) return;
    context.read<ShopState>().setProducts(products);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CoralX',
      debugShowCheckedModeBanner: false,
      theme: BrandTheme.dark,
      home: _bootstrapped
          ? const MainShell()
          : SplashScreen(
              onReady: () => setState(() => _bootstrapped = true),
            ),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  void _goTo(int index) => setState(() => _index = index);

  @override
  Widget build(BuildContext context) {
    final cartCount = context.watch<ShopState>().cartCount;

    final pages = [
      HomeScreen(onOpenShop: () => _goTo(1)),
      const ShopScreen(),
      CartScreen(onBrowse: () => _goTo(1)),
      const AccountScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _goTo,
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          const NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront_rounded),
            label: 'Shop',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: cartCount > 0,
              label: Text('$cartCount'),
              child: const Icon(Icons.shopping_basket_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: cartCount > 0,
              label: Text('$cartCount'),
              child: const Icon(Icons.shopping_basket_rounded),
            ),
            label: 'Basket',
          ),
          const NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Account',
          ),
        ],
      ),
    );
  }
}
