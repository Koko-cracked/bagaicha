import 'package:flutter/material.dart';
import '../../../../../utils/constants/color.dart';
import '../product_page.dart';
import '../../../../../common/widgets/favourite_button.dart';

class addToCard_buyNow_button extends StatelessWidget {
  const addToCard_buyNow_button({
    super.key,
    required this.isFavorite,
    required this.mounted,
    required this.widget,
  });
  final bool isFavorite;
  final bool mounted;
  final ProductPage widget;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: FavoriteButton(isFavorite: isFavorite, mounted: mounted),
          ),
        ),
        Expanded(
          flex: 5,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: OutlinedButton(
              onPressed: () {
                if (!mounted) return;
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
                if (!mounted) return;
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
