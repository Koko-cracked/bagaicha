import 'package:flutter/material.dart';
import '../models/product.dart';
import '../styles/app_styles.dart';
import '../widgets/product_card.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cupertino_icons/cupertino_icons.dart';
import 'package:scrollable_tab_view/scrollable_tab_view.dart';
import '../widgets/star_rating.dart';

class ProductPage extends StatefulWidget {
  final Product product; // take product as input

  const ProductPage({super.key, required this.product});

  @override
  _ProductPageState createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage>
    with TickerProviderStateMixin {
  final CarouselSliderController _carouselSliderController =
      CarouselSliderController();
  int _currentCarouselIndex = 0;
  int quantity = 1;
  final TextEditingController _searchController = TextEditingController();
  bool isFavorite = false;
  late TabController controller;
  @override
  void initState() {
    // Initialize the TabController with a length of 2 and a vsync provided by this class
    controller = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    // Dispose the TabController when the state is disposed to free up resources
    controller.dispose();
    super.dispose();
  }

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
            color: const Color.fromARGB(255, 255, 255, 255),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: TextField(
            readOnly: true,
            controller: _searchController,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
              hintText: 'Search products...',
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 4),
            ),

            onTap: () {
              showSearch(context: context, delegate: CustomSearchDelegate());
            },
            /*onSubmitted: (value) {
              // Implement search submission
            },*/
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                isFavorite = !isFavorite;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: isFavorite
                      ? Text('Added to wishlist')
                      : Text('Removed from wishlist'),
                  duration: Duration(milliseconds: 280),
                ),
              );
            },
            icon: AnimatedSwitcher(
              duration: Duration(milliseconds: 280),
              transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: animation, child: child),
              child: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                key: ValueKey(isFavorite),
                color: isFavorite
                    ? const Color.fromARGB(255, 244, 67, 54)
                    : const Color.fromARGB(255, 0, 0, 0),
              ),
            ),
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
                autoPlay: false,
                aspectRatio: 16 / 9,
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
              'Rs. ${widget.product.price}',
              style: Theme.of(context).textTheme.displayLarge,
            ),
            Text(
              widget.product.name,
              style: Theme.of(context).textTheme.displayMedium,
            ),

            Text(
              widget.product.description,
              style: Theme.of(context).textTheme.bodyMedium,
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
                        SnackBar(
                          content: Text('Added to cart'),
                          duration: Duration(milliseconds: 280),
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
            const SizedBox(height: 5),
            ScrollableTabBar(
              labelColor: Colors.black,
              controller: controller,
              tabs: const [
                Tab(text: 'Description'),
                Tab(text: 'Good until'),
              ],
            ),
            ScrollableTabViewWithController(
              controller: controller,
              children: [
                Text(widget.product.detailedDescription),
                Text(
                  'The product expires on ${widget.product.expiresOn.toString()}',
                ),
              ],
            ),
            const SizedBox(height: 5),
            const Text('Ratings & Reviews', style: AppStyles.titleMedium),
            const SizedBox(height: 10),
            StarRating(widget: widget),
          ],
        ),
      ),
    );
  }
}

class CustomSearchDelegate extends SearchDelegate {
  final List<String> data = [
    'Tulip',
    'Daisy',
    'Jasmine',
    'Sunflower',
    'Lily',
    'Rose',
  ];

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () {
            query = '';
          },
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, null); // Close search
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final results = data
        .where((element) => element.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(results[index]),
          onTap: () {
            close(context, results[index]); // Return selected result
          },
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final suggestions = data
        .where(
          (element) => element.toLowerCase().startsWith(query.toLowerCase()),
        )
        .toList();

    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(suggestions[index]),
          onTap: () {
            query = suggestions[index];
            showResults(context);
          },
        );
      },
    );
  }
}
