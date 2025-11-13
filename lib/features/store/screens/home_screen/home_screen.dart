import 'package:bagaicha/common/widgets/scrollable_tabs.dart';
import 'package:bagaicha/common/widgets/search_button.dart';
import '../../models/carousel_images.dart';
import 'package:flutter/material.dart';
import '../../../../utils/constants/sizes.dart';
import '../../models/product.dart';
import '../../../../common/widgets/product_card.dart';
import '../../../../common/widgets/carousel_indicator.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Koseli',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        actions: [SearchButton()],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Now on Trending',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              SizedBox(height: KSizes.lg),
              KCarousel(images: CarouselImages.image),
              SizedBox(height: KSizes.lg),
              Text(
                'Festive Specials',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              SizedBox(height: KSizes.md), //space between items
              HorizontalProductCard(products: festiveProducts),
              SizedBox(height: KSizes.lg),
              Text('On Sale', style: Theme.of(context).textTheme.titleLarge),
              VerticalProductCard(products: saleProducts),
              SizedBox(height: KSizes.lg),
              ScrollableTabs(
                tabTitles: [
                  'All Products',
                  'Bouquets',
                  'Cards',
                  'Indoor Plants',
                  'Outdoor Plants',
                ],
                tabViews: [
                  VerticalProductCard(products: allProducts),
                  VerticalProductCard(products: festiveProducts),
                  VerticalProductCard(products: saleProducts),
                  Text('Indoor Plants coming soon!'),
                  Text('Outdoor plants coming soon!'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
