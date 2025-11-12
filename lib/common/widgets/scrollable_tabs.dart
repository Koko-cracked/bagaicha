import 'package:bagaicha/utils/constants/color.dart';
import 'package:flutter/material.dart';
import 'package:scrollable_tab_view/scrollable_tab_view.dart';
import '../../features/store/models/product.dart';
import '../../../../common/widgets/product_card.dart';

class ScrollableTabs extends StatefulWidget {
  final List<Product> allProducts;
  final List<Product> festiveProducts;
  final List<Product> saleProducts;
  const ScrollableTabs({
    super.key,
    required this.allProducts,
    required this.festiveProducts,
    required this.saleProducts,
  });

  @override
  ScrollableTabsState createState() => ScrollableTabsState();
}

class ScrollableTabsState extends State<ScrollableTabs>
    with TickerProviderStateMixin {
  late TabController controller;
  @override
  void initState() {
    // Initialize the TabController with a length of 2 and a vsync provided by this class
    controller = TabController(length: 5, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    // Dispose the TabController when the state is disposed to free up resources
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      children: [
        ScrollableTabBar(
          tabAlignment: TabAlignment.start,
          isScrollable: true,
          labelColor: dark ? KColor.textWhite : KColor.textPrimary,
          controller: controller,
          tabs: const [
            Tab(text: 'All products'),
            Tab(text: 'Bouquets'),
            Tab(text: 'Cards'),
            Tab(text: 'Indoor Plants'),
            Tab(text: 'Indoor Plants'),
          ],
        ),
        ScrollableTabViewWithController(
          controller: controller,
          children: [
            VerticalProductCard(products: allProducts),
            VerticalProductCard(products: festiveProducts),
            VerticalProductCard(products: saleProducts),
            Text('Indoor Plants coming soon!'),
            Text('Indoor Plants coming soon!'),
          ],
        ),
      ],
    );
  }
}
