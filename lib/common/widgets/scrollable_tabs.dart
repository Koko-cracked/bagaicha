import 'package:bagaicha/utils/constants/color.dart';
import 'package:flutter/material.dart';
import 'package:scrollable_tab_view/scrollable_tab_view.dart';

class ScrollableTabs extends StatefulWidget {
  final List<String> tabTitles;
  final List<Widget> tabViews;
  const ScrollableTabs({
    super.key,
    required this.tabTitles,
    required this.tabViews,
  });

  @override
  ScrollableTabsState createState() => ScrollableTabsState();
}

class ScrollableTabsState extends State<ScrollableTabs>
    with TickerProviderStateMixin {
  late TabController controller;
  @override
  void initState() {
    // Initialize the TabController with a length of 2 and a vsync provided by this class
    controller = TabController(length: widget.tabTitles.length, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    // Dispose the TabController when the state is disposed to free up resources
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      children: [
        ScrollableTabBar(
          tabAlignment: TabAlignment.start,
          isScrollable: true,
          labelColor: dark ? KColor.textWhite : KColor.textPrimary,
          controller: controller,
          tabs: widget.tabTitles.map((title) => Tab(text: title)).toList(),
        ),
        ScrollableTabViewWithController(
          controller: controller,
          children: widget.tabViews,
        ),
      ],
    );
  }
}
