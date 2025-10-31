import 'package:bagaicha/styles/app_styles.dart';
import 'package:bagaicha/screens/product_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class StarRating extends StatelessWidget {
  const StarRating({super.key, required this.widget});

  final ProductPage widget;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Column(
            children: [
              Text(
                widget.product.reviews[0].rating.toString(),
                style: AppStyles.bodyExtraLarge,
              ),
              const SizedBox(height: 4),
              RatingBarIndicator(
                rating: widget.product.reviews[0].rating,
                itemBuilder: (context, index) =>
                    const Icon(Icons.star, color: AppStyles.primaryColor),
                itemCount: 5,
                itemSize: 22.0,
                direction: Axis.horizontal,
              ),
            ],
          ),
        ),

        Expanded(
          flex: 7,
          child: Column(
            children: [
              Row(
                children: [
                  Text('5', style: AppStyles.bodyMedium),
                  SizedBox(width: 4),
                  Expanded(
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.7,
                      child: LinearProgressIndicator(
                        value: 0.88,
                        minHeight: 10,
                        backgroundColor: Colors.grey.shade300,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppStyles.primaryColor,
                        ),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text('4', style: AppStyles.bodyMedium),
                  SizedBox(width: 4),
                  Expanded(
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.7,
                      child: LinearProgressIndicator(
                        value: 0.67,
                        minHeight: 10,
                        backgroundColor: Colors.grey.shade300,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppStyles.primaryColor,
                        ),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text('3', style: AppStyles.bodyMedium),
                  SizedBox(width: 4),
                  Expanded(
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.7,
                      child: LinearProgressIndicator(
                        value: 0.3,
                        minHeight: 10,
                        backgroundColor: Colors.grey.shade300,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppStyles.primaryColor,
                        ),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text('2', style: AppStyles.bodyMedium),
                  SizedBox(width: 4),
                  Expanded(
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.7,
                      child: LinearProgressIndicator(
                        value: 0.18,
                        minHeight: 10,
                        backgroundColor: Colors.grey.shade300,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppStyles.primaryColor,
                        ),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text('1', style: AppStyles.bodyMedium),
                  SizedBox(width: 4),
                  Expanded(
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.7,
                      child: LinearProgressIndicator(
                        value: 0.1,
                        minHeight: 10,
                        backgroundColor: Colors.grey.shade300,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppStyles.primaryColor,
                        ),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
