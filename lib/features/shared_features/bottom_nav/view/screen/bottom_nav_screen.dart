
import 'package:akel_saleem/features/shared_features/bottom_nav/model/bottom_nav_item_model.dart';
import 'package:akel_saleem/features/shared_features/bottom_nav/view/widgets/bottom_nav_custom.dart';
import 'package:flutter/material.dart';


class MainNavigationScreen extends StatefulWidget {
  final List<BottomNavItem> items;

  const MainNavigationScreen({super.key, required this.items});


  static MainNavigationScreenState? maybeOf(BuildContext context) =>
      context.findAncestorStateOfType<MainNavigationScreenState>();

  @override
  State<MainNavigationScreen> createState() => MainNavigationScreenState();
}

class MainNavigationScreenState extends State<MainNavigationScreen> {
  int selectedIndex = 0;

  void goTo(int index) {
    if (index == selectedIndex) return;
    setState(() => selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.transparent,
      body: IndexedStack(
        index: selectedIndex,
        children: widget.items.map((item) => item.page).toList(),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        items: widget.items,
        selectedIndex: selectedIndex,
        onItemTapped: goTo,
      ),
    );
  }
}
