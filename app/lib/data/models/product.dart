/// A marketplace product sold by an island seller on CoralX.
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.island,
    required this.category,
    required this.price,
    required this.unit,
    required this.imageAsset,
    required this.rating,
    required this.reviews,
    this.description = '',
    this.seller = '',
    this.badge,
  });

  /// Firestore document id when loaded remotely; stable slug in demo mode.
  final String id;
  final String name;
  final String island;
  final String category;
  final double price;
  final String unit;
  final String imageAsset;
  final double rating;
  final int reviews;
  final String description;
  final String seller;
  final String? badge;

  String get formattedPrice => '₹${price.toStringAsFixed(0)}';

  factory Product.fromFirestore(String id, Map<String, dynamic> data) {
    return Product(
      id: id,
      name: (data['name'] ?? 'Untitled product') as String,
      island: (data['island'] ?? 'Lakshadweep') as String,
      category: (data['category'] ?? 'Pantry') as String,
      price: (data['price'] as num?)?.toDouble() ?? 0,
      unit: (data['unit'] ?? 'pack') as String,
      imageAsset: (data['imageAsset'] ?? '') as String,
      rating: (data['rating'] as num?)?.toDouble() ?? 0,
      reviews: (data['reviews'] as num?)?.toInt() ?? 0,
      description: (data['description'] ?? '') as String,
      seller: (data['seller'] ?? '') as String,
      badge: data['badge'] as String?,
    );
  }

  Map<String, dynamic> toFirestore() => {
        'name': name,
        'island': island,
        'category': category,
        'price': price,
        'unit': unit,
        'imageAsset': imageAsset,
        'rating': rating,
        'reviews': reviews,
        'description': description,
        'seller': seller,
        'badge': badge,
      };
}
