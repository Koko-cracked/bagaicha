import 'package:bagaicha/core/providers/wishlist_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavoriteButton extends ConsumerWidget {
  final String productId;

  const FavoriteButton({super.key, required this.productId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wishlist = ref.watch(wishlistProvider); // WATCH the provider
    final isFav = wishlist.contains(productId);

    return IconButton(
      icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
      color: isFav ? Colors.red : null,
      onPressed: () {
        // READ the notifier and call toggle -> mutates the shared list
        ref.read(wishlistProvider.notifier).toggle(productId);
      },
    );
  }
}
