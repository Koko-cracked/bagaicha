import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'cart_notifier.g.dart';

@Riverpod(keepAlive: true)
class CartNotifier extends _$CartNotifier {
  CartNotifier() : super();

  @override
  List<String> build() {
    return [];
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
