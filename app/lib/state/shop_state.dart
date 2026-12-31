import 'package:flutter/foundation.dart';

import '../data/models/app_user.dart';
import '../data/models/cart_item.dart';
import '../data/models/product.dart';
import '../data/services/auth_service.dart';

/// App-wide shop state: catalogue, search/filter, basket and account.
///
/// Held in a single [ChangeNotifier] provided at the app root — intentionally
/// dependency-light so CoralX runs the same in demo and Firebase modes.
class ShopState extends ChangeNotifier {
  ShopState({AuthService? authService})
      : _auth = authService ?? AuthService();

  final AuthService _auth;

  List<Product> _products = const [];
  bool _loading = true;
  String _query = '';
  String _category = 'All';
  String _island = 'All islands';

  final Map<String, CartItem> _cart = {};
  final Set<String> _favouriteIds = {};
  AppUser? _user;

  // --- catalogue -----------------------------------------------------------
  List<Product> get products => _products;
  bool get isLoadingCatalogue => _loading;

  void setProducts(List<Product> products) {
    _products = products;
    _loading = false;
    notifyListeners();
  }

  String get query => _query;
  String get category => _category;
  String get islandFilter => _island;

  void setQuery(String value) {
    _query = value;
    notifyListeners();
  }

  void setCategory(String value) {
    _category = value;
    notifyListeners();
  }

  void setIslandFilter(String value) {
    _island = value;
    notifyListeners();
  }

  List<Product> get visibleProducts {
    final q = _query.trim().toLowerCase();
    return _products.where((p) {
      final matchesCategory = _category == 'All' || p.category == _category;
      final matchesIsland = _island == 'All islands' || p.island == _island;
      final matchesQuery = q.isEmpty ||
          p.name.toLowerCase().contains(q) ||
          p.island.toLowerCase().contains(q) ||
          p.category.toLowerCase().contains(q);
      return matchesCategory && matchesIsland && matchesQuery;
    }).toList();
  }

  // --- favourites ----------------------------------------------------------
  bool isFavourite(String productId) => _favouriteIds.contains(productId);

  void toggleFavourite(String productId) {
    if (!_favouriteIds.remove(productId)) {
      _favouriteIds.add(productId);
    }
    notifyListeners();
  }

  // --- cart ----------------------------------------------------------------
  List<CartItem> get cartItems => _cart.values.toList();
  int get cartCount => _cart.values.fold(0, (sum, i) => sum + i.quantity);
  double get cartSubtotal =>
      _cart.values.fold(0.0, (sum, i) => sum + i.lineTotal);
  double get deliveryFee => cartSubtotal == 0 || cartSubtotal >= 499 ? 0 : 49;
  double get cartTotal => cartSubtotal + deliveryFee;

  int quantityOf(String productId) => _cart[productId]?.quantity ?? 0;

  void addToCart(Product product) {
    final existing = _cart[product.id];
    _cart[product.id] = existing == null
        ? CartItem(product: product)
        : existing.copyWith(quantity: existing.quantity + 1);
    notifyListeners();
  }

  void decrement(Product product) {
    final existing = _cart[product.id];
    if (existing == null) return;
    if (existing.quantity <= 1) {
      _cart.remove(product.id);
    } else {
      _cart[product.id] = existing.copyWith(quantity: existing.quantity - 1);
    }
    notifyListeners();
  }

  void removeFromCart(String productId) {
    _cart.remove(productId);
    notifyListeners();
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  // --- account -------------------------------------------------------------
  AppUser get user => _user ?? AppUser.guest;
  bool get isSignedIn => _user != null;

  Future<void> signIn(String email, String password) async {
    _user = await _auth.signIn(email, password);
    notifyListeners();
  }

  Future<void> register(String name, String email, String password) async {
    _user = await _auth.register(name, email, password);
    notifyListeners();
  }

  void continueAsGuest() {
    _user = null;
    notifyListeners();
  }

  Future<void> signOut() async {
    await _auth.signOut();
    _user = null;
    notifyListeners();
  }
}
