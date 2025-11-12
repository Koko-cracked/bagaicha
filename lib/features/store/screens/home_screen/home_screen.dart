import '../../models/carousel_images.dart';
import 'package:flutter/material.dart';
import '../../../../utils/constants/sizes.dart';
import '../../models/product.dart';
import '../../../../common/widgets/product_card.dart';
import '../product_page/product_page.dart';
import '../../../../common/widgets/search_tab.dart';
import '../../../../common/widgets/carousel_indicator.dart';

class HomeScreen extends StatefulWidget {
  final CarouselImages carouselImages;
  const HomeScreen({super.key, required this.carouselImages});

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
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            style: IconButton.styleFrom(
              foregroundColor: Theme.of(context).iconTheme.color,
            ),
            onPressed: () {
              showSearch(context: context, delegate: CustomSearchDelegate());
            },
          ),
        ],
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
              ProductDetails(products: festiveProducts),
              SizedBox(height: KSizes.lg),
              Text('On Sale', style: Theme.of(context).textTheme.titleLarge),
              VerticalProductCard(products: saleProducts),
            ],
          ),
        ),
      ),
    );
  }
}
