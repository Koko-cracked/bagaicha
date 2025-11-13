import 'package:flutter/material.dart';

class ViewCartButton extends StatelessWidget {
  const ViewCartButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {},
      icon: const Icon(Icons.shopping_cart_outlined),
      tooltip: 'View cart',
    );
  }
}
