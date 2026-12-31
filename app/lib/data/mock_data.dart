import 'models/product.dart';

/// Local demo catalogue standing in for the Firestore `products` collection
/// until the coralx-lakshadweep project is configured. Prices in INR.
abstract final class MockData {
  static const categories = [
    'All',
    'Pantry',
    'Wellness',
    'Seafood',
    'Handmade',
    'Spices',
  ];

  static const islands = [
    'Kavaratti',
    'Agatti',
    'Amini',
    'Andrott',
    'Bitra',
    'Chetlat',
    'Kadmat',
    'Kalpeni',
    'Kiltan',
    'Minicoy',
  ];

  static const products = <Product>[
    Product(
      id: 'coconut-oil-500',
      name: 'Cold-Pressed Coconut Oil',
      island: 'Agatti',
      category: 'Wellness',
      price: 349,
      unit: '500 ml bottle',
      imageAsset: 'assets/products/coconut-oil.jpg',
      rating: 4.8,
      reviews: 214,
      description:
          'Stone-pressed the same morning the coconuts are husked. Light, '
          'fragrant oil for cooking, hair and skin — straight from Agatti groves.',
      seller: 'Agatti Reef Collective',
      badge: 'Bestseller',
    ),
    Product(
      id: 'sea-salt-flakes',
      name: 'Reef Sea Salt Flakes',
      island: 'Kavaratti',
      category: 'Spices',
      price: 129,
      unit: '200 g jar',
      imageAsset: 'assets/products/sea-salt.jpg',
      rating: 4.7,
      reviews: 98,
      description:
          'Hand-harvested solar salt from shallow reef pans, finished with a '
          'touch of island lime zest. Crisp flakes that melt cleanly.',
      seller: 'Kavaratti Salt Pans',
    ),
    Product(
      id: 'coconut-soap-trio',
      name: 'Coconut Soap Trio',
      island: 'Kalpeni',
      category: 'Handmade',
      price: 299,
      unit: 'pack of 3 bars',
      imageAsset: 'assets/products/coconut-soap.jpg',
      rating: 4.9,
      reviews: 321,
      description:
          'Cold-processed bars with coconut milk, turmeric and frangipani. '
          'Bottled reef-water freshness, zero plastic packaging.',
      seller: 'Kalpeni Atelier',
      badge: 'New',
    ),
    Product(
      id: 'dried-tuna',
      name: 'Sun-Dried Tuna',
      island: 'Minicoy',
      category: 'Seafood',
      price: 549,
      unit: '250 g pack',
      imageAsset: 'assets/products/dried-tuna.jpg',
      rating: 4.6,
      reviews: 167,
      description:
          'Line-caught tuna, salted and sun-cured on Minicoy racks using a '
          'century-old island recipe. Deep umami for curries and fry-ups.',
      seller: 'Minicoy Fisheries',
      badge: 'Limited catch',
    ),
    Product(
      id: 'coconut-oil-200',
      name: 'Coconut Oil Mini',
      island: 'Kadmat',
      category: 'Wellness',
      price: 159,
      unit: '200 ml bottle',
      imageAsset: 'assets/products/coconut-oil.jpg',
      rating: 4.5,
      reviews: 76,
      description:
          'The same cold-pressed oil in a travel size — carry the reef with you.',
      seller: 'Kadmat Women\'s SHG',
    ),
    Product(
      id: 'sea-salt-scrub',
      name: 'Sea Salt Glow Scrub',
      island: 'Amini',
      category: 'Handmade',
      price: 229,
      unit: '150 g tin',
      imageAsset: 'assets/products/sea-salt.jpg',
      rating: 4.7,
      reviews: 143,
      description:
          'Fine reef salt whipped with coconut oil and lemongrass. A gentle '
          'polish made by the Amini collective.',
      seller: 'Amini Collective',
    ),
    Product(
      id: 'soap-gift-box',
      name: 'Reef Ritual Gift Box',
      island: 'Chetlat',
      category: 'Handmade',
      price: 799,
      unit: 'gift box',
      imageAsset: 'assets/products/coconut-soap.jpg',
      rating: 5.0,
      reviews: 58,
      description:
          'Soap trio, salt scrub and coconut oil in a coir-lined keepsake box. '
          'Ships with a handwritten note from the maker.',
      seller: 'Chetlat Atelier',
      badge: 'Gift pick',
    ),
    Product(
      id: 'dried-tuna-powder',
      name: 'Tuna Powder (Podimas Style)',
      island: 'Andrott',
      category: 'Seafood',
      price: 399,
      unit: '200 g pack',
      imageAsset: 'assets/products/dried-tuna.jpg',
      rating: 4.4,
      reviews: 41,
      description:
          'Roasted dried tuna ground with black pepper and curry leaves. '
          'Sprinkle over rice, dosa or eggs for instant island flavour.',
      seller: 'Andrott Foods',
    ),
  ];
}
