import 'package:bagaicha/utils/constants/color.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import '../../../../utils/constants/sizes.dart'; // your sizes file

class KCarousel extends StatefulWidget {
  final List<String> images;
  final double height;
  final bool autoPlay;

  const KCarousel({
    super.key,
    required this.images,
    this.height = 250,
    this.autoPlay = true,
  });

  @override
  State<KCarousel> createState() => _KCarouselState();
}

class _KCarouselState extends State<KCarousel> {
  final CarouselSliderController _controller = CarouselSliderController();
  late ValueNotifier<int> currentPage;

  @override
  void initState() {
    currentPage = ValueNotifier(0);
    super.initState();
  }

  @override
  void dispose() {
    currentPage.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          carouselController: _controller,
          options: CarouselOptions(
            height: widget.height,
            autoPlay: widget.autoPlay,
            aspectRatio: 16 / 9,
            enlargeCenterPage: true,
            enableInfiniteScroll: false,
            autoPlayInterval: const Duration(seconds: 3),
            onPageChanged: (index, reason) => currentPage.value = index,
          ),
          items: widget.images.map((image) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(KSizes.borderRadiusMd),
              child: image.startsWith('http')
                  ? Image.network(
                      image,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    )
                  : Image.asset(
                      image,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
            );
          }).toList(),
        ),

        const SizedBox(height: KSizes.md),

        ValueListenableBuilder<int>(
          valueListenable: currentPage,
          builder: (_, value, __) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(widget.images.length, (index) {
                final bool active = value == index;
                return GestureDetector(
                  onTap: () => _controller.animateToPage(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: active ? 12 : 8,
                    height: active ? 12 : 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: active
                          ? KColor.primary
                          : Colors.grey.withOpacity(0.4),
                    ),
                  ),
                );
              }),
            );
          },
        ),
      ],
    );
  }
}
