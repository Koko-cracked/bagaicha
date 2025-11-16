import 'package:bagaicha/features/store/models/product.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'wishlist_provider.g.dart';

@Riverpod(keepAlive: true)
class WishlistNotifier extends _$WishlistNotifier {
  WishlistNotifier() : super();

  @override
  Set<Product> build() {
    return {};
  }

  void toggle(Product product) {
    if (state.contains(product)) {
      // remove
      state = {...state}..remove(product);
    } else {
      state = {...state}..add(product);
    }
  }

  // optional helper: quickly check if a product is favorite
  bool isFavorite(Product product) {
    return state.contains(product);
  }
}
