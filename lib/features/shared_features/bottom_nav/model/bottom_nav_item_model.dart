
import 'package:flutter/material.dart';

class BottomNavItem {
  final String title;
  final String image;
  final String activeImage;
  final Widget page;

  const BottomNavItem({
    required this.title,
    required this.image,
    required this.activeImage,
    required this.page,
  });
}

