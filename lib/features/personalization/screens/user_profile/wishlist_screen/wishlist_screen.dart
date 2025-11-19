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
          'Your Wishlists',
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(KSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: wishlistItems.map((product) {
            return Container(
              padding: const EdgeInsets.only(top: 10, bottom: 10),
              child: Row(
                children: [
                  Image.asset(product.imageUrl[0], width: 60, height: 60),
                  const SizedBox(width: 10),
                  Text('${product.name}...'),
                  const Expanded(child: SizedBox()),
                  Text('Rs.${product.price}'),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
