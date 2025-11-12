import 'package:bagaicha/common/widgets/search_tab.dart';
import 'package:flutter/material.dart';

class SearchButton extends StatelessWidget {
  const SearchButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.search),
      style: IconButton.styleFrom(
        foregroundColor: Theme.of(context).iconTheme.color,
      ),
      onPressed: () {
        showSearch(context: context, delegate: CustomSearchDelegate());
      },
    );
  }
}
