import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import '../../utils/constants/sizes.dart';
import '../../../../utils/constants/color.dart';

class KCarousel extends StatefulWidget {
  final List<String> images; // asset path or network urls
  final double height;

  const KCarousel({super.key, required this.images, this.height = 250});

  @override
  State<KCarousel> createState() => _KCarouselState();
}

class _KCarouselState extends State<KCarousel> {
  final CarouselSliderController _controller = CarouselSliderController();
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          carouselController: _controller,
          options: CarouselOptions(
            height: widget.height,
            autoPlay: true,
            aspectRatio: 16 / 9,
            enlargeCenterPage: true,
            enableInfiniteScroll: false,
            autoPlayInterval: const Duration(seconds: 2),
            onPageChanged: (index, _) {
              setState(() => _currentIndex = index);
            },
          ),
          items: widget.images.map((image) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(KSizes.borderRadiusMd),
              child: image.startsWith('http')
                  ? Image.network(image, fit: BoxFit.cover, width: 1000)
                  : Image.asset(image, fit: BoxFit.cover, width: 1000),
            );
          }).toList(),
        ),

        const SizedBox(height: KSizes.md),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: widget.images.asMap().entries.map((entry) {
            final index = entry.key;
            final isActive = _currentIndex == index;

            return GestureDetector(
              onTap: () => _controller.animateToPage(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: isActive ? 12 : 8,
                height: isActive ? 12 : 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isActive
                      ? KColor.primary
                      : Colors.grey.withOpacity(0.5),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
