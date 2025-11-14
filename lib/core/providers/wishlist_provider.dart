import 'package:flutter_riverpod/legacy.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'wishlist_provider.g.dart';

@riverpod
class WishlistNotifier extends _$WishlistNotifier {
  WishlistNotifier() : super();

  @override
  List<String> build() {
    return const [];
  }

  void toggle(String productId) {
    if (state.contains(productId)) {
      // remove
      state = state.where((id) => id != productId).toList();
    } else {
      // add
      state = [...state, productId];
    }
  }

  // optional helper: quickly check if a product is favorite
  bool isFavorite(String productId) {
    return state.contains(productId);
  }
}
