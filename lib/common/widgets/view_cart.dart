import 'package:bagaicha/core/providers/navigation_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ViewCartButton extends ConsumerWidget {
  const ViewCartButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IconButton(
      onPressed: () {
        // Set bottom nav index to the Cart tab (example index 1)
        ref.read(bottomNavIndexProvider.notifier).state = 1;

        // If ProductPage was pushed on top of MainScreen and you want to return
        // to the MainScreen to show the tab, pop the current route:
        if (Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
        }
      },
      icon: const Icon(Icons.shopping_cart_outlined),
      tooltip: 'View cart',
    );
  }
}
