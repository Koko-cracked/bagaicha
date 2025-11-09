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
  final List<Product> festiveProducts;
  final List<Product> saleProducts;
  const HomeScreen({
    super.key,
    required this.carouselImages,
    required this.festiveProducts,
    required this.saleProducts,
  });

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
              SizedBox(
                height: 300,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: festiveProducts.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                ProductPage(product: festiveProducts[index]),
                          ),
                        ); // Navigate to product details
                      },
                      child: Container(
                        width: 200,
                        margin: const EdgeInsets.only(right: 12),
                        child: ProductCard(
                          product: festiveProducts[index],
                          isGrid: false,
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: KSizes.lg),
              Text('On Sale', style: Theme.of(context).textTheme.titleLarge),
              GridView.builder(
                itemCount: saleProducts.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 0.7,
                ),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ProductPage(product: saleProducts[index]),
                        ),
                      );
                    },

                    child: ProductCard(
                      product: saleProducts[index],
                      isGrid: true,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
