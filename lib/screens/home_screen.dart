import 'package:bagaicha/models/carousel_images.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../styles/app_styles.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import 'product_page.dart';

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
  final CarouselSliderController _carouselSliderController =
      CarouselSliderController();
  int _currentCarouselIndex = 0;
  @override
  Widget build(BuildContext context) {
    final images = CarouselImages.image;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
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
              const Text('Now Trending', style: AppStyles.titleMedium),
              AppStyles.sectionSpacing,
              CarouselSlider(
                carouselController: _carouselSliderController, // 👈 Connected
                options: CarouselOptions(
                  height: 250,
                  autoPlay: true,
                  aspectRatio: 16 / 9,
                  enlargeCenterPage: true,
                  enableInfiniteScroll: false,
                  reverse: false,
                  autoPlayInterval: const Duration(seconds: 2),
                  onPageChanged: (index, reason) {
                    setState(() {
                      _currentCarouselIndex = index;
                    });
                  },
                ),
                items: CarouselImages.image.map((image) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(image, fit: BoxFit.cover, width: 1000),
                  );
                }).toList(),
              ),
              SizedBox(height: 12), // Space between carousel and indicators
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: images.asMap().entries.map((entry) {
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
              AppStyles.sectionSpacing,
              const Text('Festive Specials', style: AppStyles.titleMedium),
              AppStyles.itemSpacing,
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
              AppStyles.sectionSpacing,
              const Text('On Sale', style: AppStyles.titleMedium),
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
