import 'package:bagaicha/utils/device/device_utility.dart';
import '../product_page.dart';
import '../../../models/product.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:readmore/readmore.dart';
import '../../../../../../utils/constants/color.dart';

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
                getAverageRating(widget.product.reviews).toStringAsFixed(1),
                style: Theme.of(context).textTheme.displayLarge,
              ),
              const SizedBox(height: 4),
              RatingBarIndicator(
                rating: getAverageRating(widget.product.reviews),
                itemBuilder: (context, index) =>
                    const Icon(Icons.star, color: KColor.primary),
                itemCount: 5,
                itemSize: 22.0,
                direction: Axis.horizontal,
              ),
              Text(" (${widget.product.reviews.length} reviews)"),
            ],
          ),
        ),

        Expanded(
          flex: 7,
          child: Column(
            children: [
              Row(
                children: [
                  Text('5', style: Theme.of(context).textTheme.bodyMedium),
                  SizedBox(width: 4),
                  Expanded(
                    child: SizedBox(
                      width: DeviceUtility.screenWidth(context) * 0.7,
                      child: LinearProgressIndicator(
                        value: 0.88,
                        minHeight: 10,
                        backgroundColor: Colors.grey.shade300,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          KColor.primary,
                        ),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text('4', style: Theme.of(context).textTheme.bodyMedium),
                  SizedBox(width: 4),
                  Expanded(
                    child: SizedBox(
                      width: DeviceUtility.screenWidth(context) * 0.7,
                      child: LinearProgressIndicator(
                        value: 0.67,
                        minHeight: 10,
                        backgroundColor: Colors.grey.shade300,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          KColor.primary,
                        ),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text('3', style: Theme.of(context).textTheme.bodyMedium),
                  SizedBox(width: 4),
                  Expanded(
                    child: SizedBox(
                      width: DeviceUtility.screenWidth(context) * 0.7,
                      child: LinearProgressIndicator(
                        value: 0.3,
                        minHeight: 10,
                        backgroundColor: Colors.grey.shade300,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          KColor.primary,
                        ),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text('2', style: Theme.of(context).textTheme.bodyMedium),
                  SizedBox(width: 4),
                  Expanded(
                    child: SizedBox(
                      width: DeviceUtility.screenWidth(context) * 0.7,
                      child: LinearProgressIndicator(
                        value: 0.18,
                        minHeight: 10,
                        backgroundColor: Colors.grey.shade300,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          KColor.primary,
                        ),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text('1', style: Theme.of(context).textTheme.bodyMedium),
                  SizedBox(width: 4),
                  Expanded(
                    child: SizedBox(
                      width: DeviceUtility.screenWidth(context) * 0.7,
                      child: LinearProgressIndicator(
                        value: 0.1,
                        minHeight: 10,
                        backgroundColor: Colors.grey.shade300,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          KColor.primary,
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

class ReviewList extends StatelessWidget {
  const ReviewList({super.key, required this.widget});

  final ProductPage widget;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Show average rating

        // Review list
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: widget.product.reviews.length,
          itemBuilder: (context, index) {
            final review = widget.product.reviews[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: dark ? KColor.backgroundDark : KColor.backgroundLight,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: dark ? KColor.borderDark : KColor.borderLight,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          review.reviewerName,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        Text(
                          "${review.date.day}/${review.date.month}/${review.date.year}",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    RatingBarIndicator(
                      rating: review.rating,
                      itemBuilder: (context, index) =>
                          const Icon(Icons.star, color: KColor.primary),
                      itemCount: 5,
                      itemSize: 18.0,
                      direction: Axis.horizontal,
                    ),

                    const SizedBox(height: 8),
                    ReadMoreText(
                      review.comment,
                      trimLines: 2,
                      trimMode: TrimMode.Line,
                      trimCollapsedText: '...Read more',
                      trimExpandedText: ' Show less',
                      moreStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: KColor.primary,
                      ),
                      lessStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: KColor.primary,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

double getAverageRating(List<Review> reviews) {
  if (reviews.isEmpty) return 0.0;
  double total = 0.0;
  for (var review in reviews) {
    total += review.rating;
  }
  return total / reviews.length;
}
