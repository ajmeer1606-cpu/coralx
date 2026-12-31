import 'package:cloud_firestore/cloud_firestore.dart';

import '../../core/firebase_bootstrap.dart';
import '../mock_data.dart';
import '../models/product.dart';

/// Catalogue source.
///
/// Reads the Firestore `products` collection when Firebase is configured;
/// otherwise (and on any read failure) falls back to the local demo
/// catalogue so CoralX always opens with a working shop.
class ProductRepository {
  ProductRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  Future<List<Product>> fetchProducts() async {
    if (!FirebaseBootstrap.isReady) return MockData.products;
    try {
      final snapshot = await _firestore
          .collection('products')
          .orderBy('name')
          .get()
          .timeout(const Duration(seconds: 8));
      if (snapshot.docs.isEmpty) return MockData.products;
      return snapshot.docs
          .map((doc) => Product.fromFirestore(doc.id, doc.data()))
          .toList();
    } catch (_) {
      return MockData.products;
    }
  }
}
