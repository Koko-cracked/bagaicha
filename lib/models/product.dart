class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final List<String> imageUrl;
  final bool isOnSale;
  final double? originalPrice;
  final String category;
  final String detailedDescription;
  final DateTime expiresOn;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    this.isOnSale = false,
    this.originalPrice,
    required this.category,
    this.detailedDescription = '',
    DateTime? expiresOn,
  }) : expiresOn = expiresOn ?? DateTime.now().add(const Duration(days: 30));
}

// Festive products
final List<Product> festiveProducts = [
  Product(
    id: '1',
    name: 'Dashain Jamara Set',
    description: 'Traditional flowers for Dashain festival',
    price: 2499.99,
    imageUrl: [
      'assets/images/dashain_jamara.jpg',
      'assets/images/dashain_jamara_2.jpg',
      'assets/images/dashain_jamara_3.jpg',
    ],
    category: 'Festive',
    detailedDescription:
        'This Dashain Jamara Set includes fresh barley grass, perfect for your Dashain celebrations. Grown with care, these jamaras are vibrant and healthy, symbolizing prosperity and good fortune for the coming year. Each set is hand-tied and ready for your traditional rituals.',
    expiresOn: DateTime.now().add(const Duration(days: 30)),
  ),
  Product(
    id: '2',
    name: 'Tihar Sayapatri Mala Set',
    description: 'Fresh marigolds for Tihar celebrations',
    price: 1799.99,
    imageUrl: [
      'assets/images/marigold_necklace.jpg',
      'assets/images/marigold_necklace_2.jpg',
      'assets/images/marigold_necklace_3.jpg',
    ],
    category: 'Festive',
    detailedDescription:
        'Celebrate Tihar with our Sayapatri Mala Set, featuring vibrant marigold flowers known for their auspicious significance. These garlands are perfect for decorating your home and worship spaces during the festival. Each mala is handcrafted to ensure freshness and beauty, adding a festive touch to your celebrations.',
    expiresOn: DateTime.now().add(const Duration(days: 20)),
  ),
  Product(
    id: '3',
    name: 'Festival Rose Arrangement',
    description: 'Elegant roses for special occasions',
    price: 1799.99,
    imageUrl: [
      'assets/images/festival_roses.jpg',
      'assets/images/festival_roses_2.jpg',
      'assets/images/festival_roses_3.jpg',
    ],
    category: 'Festive',
    detailedDescription:
        'Our Festival Rose Arrangement is a stunning collection of fresh roses, perfect for adding elegance to any special occasion. Handpicked for their vibrant colors and fragrance, these roses are arranged beautifully to create a centerpiece that will captivate your guests. Ideal for festivals, celebrations, or as a thoughtful gift.',
    expiresOn: DateTime.now().add(const Duration(days: 15)),
  ),
  Product(
    id: '4',
    name: 'Traditional Flower Basket',
    description: 'Perfect for puja and celebrations',
    price: 2999.99,
    imageUrl: [
      'assets/images/traditional_basket.jpg',
      'assets/images/traditional_basket_2.jpg',
      'assets/images/traditional_basket_3.jpg',
    ],
    category: 'Festive',
    detailedDescription:
        'This Traditional Flower Basket is thoughtfully curated for your puja and festive celebrations. It includes a variety of fresh flowers such as marigolds, roses, and jasmine, arranged in a beautiful basket. Each flower is selected for its freshness and vibrant color, making it an ideal offering for your religious ceremonies or a charming gift for loved ones.',
    expiresOn: DateTime.now().add(const Duration(days: 25)),
  ),
];

// Sale products
final List<Product> saleProducts = [
  Product(
    id: '5',
    name: 'Summer Clearance Roses',
    description: 'Limited time offer',
    price: 1199.99,
    originalPrice: 2000.00,
    imageUrl: [
      'assets/images/festival_roses.jpg',
      'assets/images/festival_roses_2.jpg',
      'assets/images/festival_roses_3.jpg',
    ],
    isOnSale: true,
    category: 'Sale',
    detailedDescription:
        'Take advantage of our Summer Clearance Roses, available at a special discounted price. These beautiful roses are perfect for any occasion, whether you\'re celebrating a birthday, anniversary, or just want to brighten someone\'s day. Don\'t miss out on this limited-time offer!',
    expiresOn: DateTime.now().add(const Duration(days: 30)),
  ),
  Product(
    id: '6',
    name: 'Discount Lily Bundle',
    description: 'Fresh lilies on clearance',
    price: 1499.99,
    originalPrice: 2500.00,
    imageUrl: [
      'assets/images/marigold_necklace.jpg',
      'assets/images/marigold_necklace_2.jpg',
      'assets/images/marigold_necklace_3.jpg',
    ],
    isOnSale: true,
    category: 'Sale',
    detailedDescription:
        'Our Discount Lily Bundle offers fresh, fragrant lilies at a reduced price. Perfect for adding elegance to your home or as a thoughtful gift, these lilies are sure to impress. Hurry, as this offer is only available while supplies last!',
    expiresOn: DateTime.now().add(const Duration(days: 15)),
  ),
  Product(
    id: '7',
    name: 'Clearance Orchids',
    description: 'Beautiful orchids at great price',
    price: 1799.99,
    originalPrice: 3000.00,
    imageUrl: [
      'assets/images/dashain_jamara.jpg',
      'assets/images/dashain_jamara_2.jpg',
      'assets/images/dashain_jamara_3.jpg',
    ],
    isOnSale: true,
    category: 'Sale',
    detailedDescription:
        'Our Clearance Orchids are a stunning choice for anyone looking to add a touch of sophistication to their space. These orchids are available at a special price, making them an excellent value for their beauty and elegance. Perfect for gifting or personal enjoyment.',
    expiresOn: DateTime.now().add(const Duration(days: 20)),
  ),
];
