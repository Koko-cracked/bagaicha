import 'package:bagaicha/common/widgets/product_card.dart';
import 'package:bagaicha/core/providers/wishlist_provider.dart';
import 'package:bagaicha/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OrderScreen extends ConsumerStatefulWidget {
  const OrderScreen({super.key});

  @override
  ConsumerState<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends ConsumerState<OrderScreen> {
  @override
  Widget build(BuildContext context) {
    final wishlistItems = ref.watch(wishlistProvider).toList();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Order Screen',
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(KSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            wishlistItems.isEmpty
                ? Text('No items in cart yet.')
                : VerticalProductCard(products: wishlistItems),
          ],
        ),
      ),
    );
  }
}
/* wishlistItems.isEmpty
                ? Text('No items in cart yet.')
                : VerticalProductCard(products: wishlistItems),*/