class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final List<String> imageUrl;
  final bool isOnSale;
  final double? originalPrice;
  final String category;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    this.isOnSale = false,
    this.originalPrice,
    required this.category,
  });
}

// Festive products
final List<Product> festiveProducts = [
  Product(
    id: '1',
    name: 'Dashain Jamara Set',
    description: 'Traditional flowers for Dashain festival',
    price: 2500,
    imageUrl: [
      'assets/images/dashain_jamara.jpg',
      'assets/images/dashain_jamara_2.jpg',
      'assets/images/dashain_jamara_3.jpg',
    ],
    category: 'Festive',
  ),
  Product(
    id: '2',
    name: 'Tihar Sayapatri Mala Set',
    description: 'Fresh marigolds for Tihar celebrations',
    price: 1800,
    imageUrl: [
      'assets/images/marigold_necklace.jpg',
      'assets/images/marigold_necklace_2.jpg',
      'assets/images/marigold_necklace_3.jpg',
    ],
    category: 'Festive',
  ),
  Product(
    id: '3',
    name: 'Festival Rose Arrangement',
    description: 'Elegant roses for special occasions',
    price: 2200,
    imageUrl: [
      'assets/images/festival_roses.jpg',
      'assets/images/festival_roses_2.jpg',
      'assets/images/festival_roses_3.jpg',
    ],
    category: 'Festive',
  ),
  Product(
    id: '4',
    name: 'Traditional Flower Basket',
    description: 'Perfect for puja and celebrations',
    price: 3000,
    imageUrl: [
      'assets/images/traditional_basket.jpg',
      'assets/images/traditional_basket_2.jpg',
      'assets/images/traditional_basket_3.jpg',
    ],
    category: 'Festive',
  ),
];

// Sale products
final List<Product> saleProducts = [
  Product(
    id: '5',
    name: 'Summer Clearance Roses',
    description: 'Limited time offer',
    price: 1200,
    originalPrice: 2000,
    imageUrl: [
      'assets/images/festival_roses.jpg',
      'assets/images/festival_roses_2.jpg',
      'assets/images/festival_roses_3.jpg',
    ],
    isOnSale: true,
    category: 'Sale',
  ),
  Product(
    id: '6',
    name: 'Discount Lily Bundle',
    description: 'Fresh lilies on clearance',
    price: 1500,
    originalPrice: 2500,
    imageUrl: [
      'assets/images/marigold_necklace.jpg',
      'assets/images/marigold_necklace_2.jpg',
      'assets/images/marigold_necklace_3.jpg',
    ],
    isOnSale: true,
    category: 'Sale',
  ),
  Product(
    id: '7',
    name: 'Clearance Orchids',
    description: 'Beautiful orchids at great price',
    price: 1800,
    originalPrice: 3000,
    imageUrl: [
      'assets/images/dashain_jamara.jpg',
      'assets/images/dashain_jamara_2.jpg',
      'assets/images/dashain_jamara_3.jpg',
    ],
    isOnSale: true,
    category: 'Sale',
  ),
];
