import 'package:bagaicha/features/store/screens/product_page/product_page.dart';
import 'package:flutter/material.dart';
import '../../../../../utils/constants/color.dart';

class QuantitySelector extends StatefulWidget {
  const QuantitySelector({super.key, required this.widget});
  final ProductPage widget;
  @override
  QuantitySelectorState createState() => QuantitySelectorState();
}

class QuantitySelectorState extends State<QuantitySelector> {
  int quantity = 1;
  void _incrementQuantity() => setState(() => quantity++);
  void _decrementQuantity() => setState(() {
    if (quantity > 1) quantity--;
  });
  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        OutlinedButton(
          onPressed: () {
            _decrementQuantity();
          },
          style: OutlinedButton.styleFrom(
            backgroundColor: KColor.lightGray,
            side: BorderSide(
              width: 0.3,
              color: dark ? KColor.backgroundLight : KColor.backgroundDark,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text("-", style: Theme.of(context).textTheme.titleMedium),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Text(
            "$quantity",
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
        OutlinedButton(
          onPressed: () {
            _incrementQuantity();
          },
          style: OutlinedButton.styleFrom(
            backgroundColor: KColor.lightGray,
            side: BorderSide(
              width: 0.3,
              color: dark ? KColor.backgroundLight : KColor.backgroundDark,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text("+", style: Theme.of(context).textTheme.bodyLarge),
        ),
        SizedBox(width: 5),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () {
              if (!mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Added ${widget.widget.product.name} to cart'),
                  duration: Duration(milliseconds: 280),
                ),
              ); // handle add to cart
            },

            icon: Icon(
              Icons.shopping_cart,
              color: dark ? KColor.backgroundLight : KColor.backgroundDark,
            ),
            label: Text(
              "Add to Cart",
              style: Theme.of(context).textTheme.bodyLarge,
            ),

            style: OutlinedButton.styleFrom(
              backgroundColor: const Color.fromARGB(18, 56, 55, 55),
              minimumSize: const Size(double.infinity, 50),
              side: BorderSide(
                width: 0.3,
                color: dark ? KColor.backgroundLight : KColor.backgroundDark,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
