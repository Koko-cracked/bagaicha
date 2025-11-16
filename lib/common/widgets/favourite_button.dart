import 'package:bagaicha/core/providers/wishlist_provider.dart';
import 'package:bagaicha/features/store/models/product.dart';
import 'package:bagaicha/utils/constants/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavoriteButton extends ConsumerWidget {
  final Product product;

  const FavoriteButton({super.key, required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wishlist = ref.watch(wishlistProvider); // WATCH the provider
    final isFav = wishlist.contains(product);

    return IconButton(
      icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
      color: isFav ? KColor.primary : null,
      onPressed: () {
        // READ the notifier and call toggle -> mutates the shared list
        ref.read(wishlistProvider.notifier).toggle(product);
      },
    );
  }
}
