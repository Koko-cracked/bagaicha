import 'package:flutter/material.dart';
import '../models/product.dart';
import '../styles/app_styles.dart';
import '../widgets/product_card.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cupertino_icons/cupertino_icons.dart';

class ProductPage extends StatefulWidget {
  final Product product; // take product as input

  const ProductPage({super.key, required this.product});

  @override
  _ProductPageState createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  final CarouselSliderController _carouselSliderController =
      CarouselSliderController();
  int _currentCarouselIndex = 0;
  int quantity = 1;
  final TextEditingController _searchController = TextEditingController();

  void _incrementQuantity() => setState(() => quantity++);
  void _decrementQuantity() => setState(() {
    if (quantity > 1) quantity--;
  });
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Container(
          width: double.infinity,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
              hintText: 'Search products...',
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 8),
            ),
            onChanged: (value) {
              // Implement search functionality
            },
            onSubmitted: (value) {
              // Implement search submission
            },
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.favorite_border),
            tooltip: 'Add to favorites',
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.shopping_cart_outlined),
            tooltip: 'View cart',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CarouselSlider(
              carouselController: _carouselSliderController,
              options: CarouselOptions(
                height: 300,
                autoPlay: false,
                enlargeCenterPage: true,
                enableInfiniteScroll: false,
                onPageChanged: (index, reason) {
                  setState(() {
                    _currentCarouselIndex = index;
                  });
                },
              ),
              items: widget.product.imageUrl.map((image) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(image, fit: BoxFit.cover, width: 1500),
                );
              }).toList(),
            ),
            SizedBox(height: 12), // Space between carousel and indicators
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: widget.product.imageUrl.asMap().entries.map((entry) {
                final idx = entry.key;
                final bool isActive = _currentCarouselIndex == idx;
                return GestureDetector(
                  onTap: () => _carouselSliderController.animateToPage(
                    idx,
                  ), // ✅ Works now!
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: isActive ? 12 : 8,
                    height: isActive ? 12 : 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isActive
                          ? Theme.of(context).primaryColor
                          // ignore: deprecated_member_use
                          : Colors.grey.withOpacity(0.5),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 20),
            Text(
              widget.product.name,
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: 10),
            Text(
              widget.product.description,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 10),
            Text(
              'Rs.${widget.product.price}',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                OutlinedButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(
                      Color.fromARGB(18, 56, 55, 55),
                    ),
                    overlayColor: WidgetStateProperty.all(
                      Color.fromARGB(26, 0, 0, 0),
                    ),
                  ),
                  onPressed: _decrementQuantity,
                  child: Text(
                    "-",
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Text(
                    '$quantity',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
                OutlinedButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(
                      Color.fromARGB(18, 56, 55, 55),
                    ),
                    overlayColor: WidgetStateProperty.all(
                      Color.fromARGB(26, 0, 0, 0),
                    ),
                  ),
                  onPressed: _incrementQuantity,
                  child: Text(
                    "+",
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Added to cart'),
                          duration: Duration(milliseconds: 150),
                        ),
                      ); // handle add to cart
                    },
                    icon: const Icon(Icons.shopping_cart),
                    label: Text(
                      "Add to Cart",
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),

                    style: OutlinedButton.styleFrom(
                      overlayColor: const Color.fromARGB(26, 0, 0, 0),
                      iconColor: const Color.fromARGB(255, 0, 0, 0),
                      backgroundColor: const Color.fromARGB(18, 56, 55, 55),
                      minimumSize: const Size(double.infinity, 50),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
