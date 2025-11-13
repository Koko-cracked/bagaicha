import 'package:flutter/material.dart';
import '../../../../../utils/constants/color.dart';
import '../product_page.dart';

class BuyButton extends StatelessWidget {
  const BuyButton({super.key, required this.widget});
  final ProductPage widget;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 5,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: OutlinedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Added ${widget.product.name} to cart'),
                    duration: Duration(milliseconds: 280),
                  ),
                ); // handle add to cart
              },
              style: OutlinedButton.styleFrom(
                backgroundColor: const Color.fromARGB(18, 56, 55, 55),
                minimumSize: const Size(double.infinity, 60),
                side: BorderSide(width: 0.3, color: KColor.primary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),

              child: Text(
                'Add to Cart',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: KColor.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),

        Expanded(
          flex: 5,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Proceeding to buy ${widget.product.name}'),
                    duration: Duration(milliseconds: 400),
                  ),
                ); // handle buy now
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 60),
                backgroundColor: const Color.fromARGB(255, 233, 30, 99),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Buy Now',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: const Color.fromARGB(255, 255, 255, 255),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
