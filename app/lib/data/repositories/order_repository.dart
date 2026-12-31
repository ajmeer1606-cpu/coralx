import 'package:cloud_firestore/cloud_firestore.dart';

import '../../core/firebase_bootstrap.dart';
import '../models/cart_item.dart';

/// One placed order, ready to be written to Firestore `orders`.
class Order {
  const Order({
    required this.id,
    required this.items,
    required this.total,
    required this.name,
    required this.island,
    required this.createdAt,
  });

  final String id;
  final List<CartItem> items;
  final double total;
  final String name;
  final String island;
  final DateTime createdAt;
}

/// Persists orders to Firestore when Firebase is configured; in demo mode it
/// returns a locally generated order so checkout completes end-to-end.
class OrderRepository {
  OrderRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;
  int _localSeq = 0;

  Future<Order> placeOrder({
    required List<CartItem> items,
    required double total,
    required String name,
    required String island,
    required String address,
    String? userId,
  }) async {
    final createdAt = DateTime.now();
    if (FirebaseBootstrap.isReady) {
      final ref = await _firestore.collection('orders').add({
        'items': items
            .map(
              (i) => {
                'productId': i.product.id,
                'name': i.product.name,
                'price': i.product.price,
                'quantity': i.quantity,
              },
            )
            .toList(),
        'total': total,
        'name': name,
        'island': island,
        'address': address,
        'userId': userId,
        'status': 'placed',
        'createdAt': FieldValue.serverTimestamp(),
      });
      return Order(
        id: ref.id,
        items: items,
        total: total,
        name: name,
        island: island,
        createdAt: createdAt,
      );
    }
    _localSeq += 1;
    return Order(
      id: 'CX-DEMO-${createdAt.year}-$_localSeq',
      items: items,
      total: total,
      name: name,
      island: island,
      createdAt: createdAt,
    );
  }
}
