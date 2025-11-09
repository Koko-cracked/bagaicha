import 'package:bagaicha/common/widgets/carousel_indicator.dart';
import 'package:flutter/material.dart';
import 'package:scrollable_tab_view/scrollable_tab_view.dart';
import '../../models/product.dart';
import '../../../../common/widgets/product_card.dart';
import 'widgets/star_rating.dart';
import '../../../../common/widgets/search_tab.dart';
import 'widgets/addtocart_buynow.dart';
import '../../../../common/widgets/favourite_button.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/color.dart';

class ProductPage extends StatefulWidget {
  final Product product; // take product as input

  const ProductPage({super.key, required this.product});

  @override
  _ProductPageState createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage>
    with TickerProviderStateMixin {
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
    _searchController.dispose();

    super.dispose();
  }

  double getAverageRating() {
    if (widget.product.reviews.isEmpty) return 0;
    double total = widget.product.reviews.fold(
      0,
      (sum, review) => sum + review.rating,
    );
    return total / widget.product.reviews.length;
  }

  void _incrementQuantity() => setState(() => quantity++);
  void _decrementQuantity() => setState(() {
    if (quantity > 1) quantity--;
  });
  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final suggestedProducts = [
      festiveProducts,
      saleProducts,
    ].expand((x) => x).where((p) => p.name != widget.product.name).toList();
    return Scaffold(
      bottomNavigationBar: addToCard_buyNow_button(
        mounted: mounted,
        widget: widget,
        isFavorite: isFavorite,
      ),
      appBar: AppBar(
        title: SearchTab(searchController: _searchController, mounted: mounted),
        actions: [
          FavoriteButton(isFavorite: isFavorite, mounted: mounted),

          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.shopping_cart_outlined),
            tooltip: 'View cart',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(KSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            KCarousel(images: widget.product.imageUrl),

            const SizedBox(height: KSizes.lg),
            Text(
              'Rs. ${widget.product.price}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text(
              widget.product.name,
              style: Theme.of(context).textTheme.titleMedium,
            ),

            Text(
              widget.product.description,
              style: Theme.of(context).textTheme.titleMedium,
            ),

            const SizedBox(height: 10),
            Row(
              children: [
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    backgroundColor: KColor.lightGray,
                    side: BorderSide(
                      width: 0.3,
                      color: dark
                          ? KColor.backgroundLight
                          : KColor.backgroundDark,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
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
                  style: OutlinedButton.styleFrom(
                    backgroundColor: KColor.lightGray,
                    side: BorderSide(
                      width: 0.3,
                      color: dark
                          ? KColor.backgroundLight
                          : KColor.backgroundDark,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: _incrementQuantity,
                  child: Text(
                    "+",
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
                SizedBox(width: 5),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      if (!mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Added to cart'),
                          duration: Duration(milliseconds: 280),
                        ),
                      ); // handle add to cart
                    },

                    icon: Icon(
                      Icons.shopping_cart,
                      color: dark
                          ? KColor.backgroundLight
                          : KColor.backgroundDark,
                    ),
                    label: Text(
                      "Add to Cart",
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),

                    style: OutlinedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(18, 56, 55, 55),
                      minimumSize: const Size(double.infinity, 50),
                      side: BorderSide(
                        width: 0.3,
                        color: dark
                            ? KColor.backgroundLight
                            : KColor.backgroundDark,
                      ),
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
              labelColor: dark ? KColor.textWhite : KColor.textPrimary,
              controller: controller,
              tabs: const [
                Tab(text: ('Description')),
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

            Text(
              'Ratings & Reviews',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            StarRating(widget: widget),
            ReviewList(widget: widget),
            SizedBox(
              height: 280,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: suggestedProducts.length,
                itemBuilder: (context, index) {
                  final product = suggestedProducts[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProductPage(product: product),
                        ),
                      );
                    },
                    child: Container(
                      width: 160,
                      margin: const EdgeInsets.only(right: 12),
                      child: ProductCard(product: product),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
