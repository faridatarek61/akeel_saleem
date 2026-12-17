import 'package:akel_saleem/features/shared_features/bottom_nav/model/bottom_nav_item_model.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';

import 'dart:ui';

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemTapped;
  final List<BottomNavItem> items;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
    required this.items,
  });

  static const Color selectedColor = Color(0xFF751344);
  static const Color circleColor = Color(0xFFFAF0F4);

  static const double _itemSize = 66;
  static const double _gap = 8;
  static const double _barPadding = 12;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 15),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
            child: Container(
              padding: const EdgeInsets.all(_barPadding),
              decoration: BoxDecoration(
                color: selectedColor.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(50),
                border: Border.all(
                  color: ColorManager.whiteFF.withValues(alpha: 0.55),
                  width: 1.2,
                ),
              ),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final others = items.length - 1;
                  final selectedWidth =
                      (constraints.maxWidth - others * (_itemSize + _gap))
                          .clamp(_itemSize, double.infinity);

                  return Row(
                    children: [
                      for (var i = 0; i < items.length; i++) ...[
                        if (i > 0) const SizedBox(width: _gap),
                        _NavItem(
                          item: items[i],
                          isSelected: i == selectedIndex,
                          width: i == selectedIndex ? selectedWidth : _itemSize,
                          onTap: () => onItemTapped(i),
                        ),
                      ],
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final BottomNavItem item;
  final bool isSelected;
  final double width;
  final VoidCallback onTap;

  const _NavItem({
    required this.item,
    required this.isSelected,
    required this.width,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        width: width,
        height: CustomBottomNavBar._itemSize,
        decoration: BoxDecoration(
          color: isSelected
              ? CustomBottomNavBar.selectedColor
              : CustomBottomNavBar.circleColor,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              isSelected ? item.activeImage : item.image,
              width: 26,
              height: 26,
              fit: BoxFit.contain,
            ),
            if (isSelected) ...[
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  item.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: ColorManager.whiteFF,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
