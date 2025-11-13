import 'package:bagaicha/common/widgets/carousel_indicator.dart';
import 'package:bagaicha/common/widgets/quantity_selector.dart';
import 'package:bagaicha/common/widgets/scrollable_tabs.dart';
import 'package:flutter/material.dart';
import '../../models/product.dart';
import '../../../../common/widgets/product_card.dart';
import 'widgets/star_rating.dart';
import '../../../../common/widgets/search_tab.dart';
import 'widgets/addtocart_buynow.dart';
import '../../../../common/widgets/favourite_button.dart';
import '../../../../utils/constants/sizes.dart';

class ProductPage extends StatefulWidget {
  final Product product; // take product as input
  const ProductPage({super.key, required this.product});
  @override
  ProductPageState createState() => ProductPageState();
}

class ProductPageState extends State<ProductPage> {
  bool isFavorite = false;
  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final suggestedProducts = [
      festiveProducts,
      saleProducts,
    ].expand((x) => x).where((p) => p.name != widget.product.name).toList();
    return Scaffold(
      bottomNavigationBar: addToCard_buyNow_button(
        widget: widget,
        isFavorite: isFavorite,
      ),
      appBar: AppBar(
        title: SearchTab(),
        actions: [
          FavoriteButton(isFavorite: !isFavorite),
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
            QuantitySelector(),
            const SizedBox(height: 5),
            ScrollableTabs(
              tabTitles: ['Description', 'Expires on', 'Seller Info'],
              tabViews: [
                Text(widget.product.detailedDescription),
                Text(
                  'The product expires on ${widget.product.expiresOn.toString()}',
                ),
                Text(widget.product.sellerInfo),
              ],
            ),
            StarRating(widget: widget),
            ReviewList(widget: widget),
            HorizontalProductCard(products: suggestedProducts),
          ],
        ),
      ),
    );
  }
}
