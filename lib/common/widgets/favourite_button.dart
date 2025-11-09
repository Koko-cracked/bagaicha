import 'package:flutter/material.dart';

import '../../utils/constants/color.dart';

class FavoriteButton extends StatefulWidget {
  final bool isFavorite;
  final bool mounted;

  const FavoriteButton({
    super.key,
    required this.isFavorite,
    required this.mounted,
  });

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  late bool isFavorite;

  @override
  void initState() {
    super.initState();
    isFavorite = widget.isFavorite;
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return IconButton(
      onPressed: () {
        if (!mounted) return;
        setState(() {
          isFavorite = !isFavorite;
        });
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: isFavorite
                ? Text('Added to wishlist')
                : Text('Removed from wishlist'),
            duration: Duration(milliseconds: 280),
          ),
        );
      },
      icon: AnimatedSwitcher(
        duration: Duration(milliseconds: 280),
        transitionBuilder: (child, animation) =>
            ScaleTransition(scale: animation, child: child),
        child: Icon(
          isFavorite ? Icons.favorite : Icons.favorite_border,
          key: ValueKey(isFavorite),
          color: isFavorite
              ? KColor.primary
              : (dark ? KColor.white : KColor.black),
        ),
      ),
      tooltip: 'Add to favorites',
    );
  }
}
