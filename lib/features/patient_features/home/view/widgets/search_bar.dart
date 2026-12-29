


import 'dart:ui';

import 'package:akel_saleem/utils/custom_widgets/glass_container.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({super.key, this.onFilterTap, this.onChanged});

  final VoidCallback? onFilterTap;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      height: 56,
      padding: const EdgeInsetsDirectional.only(start: 16, end: 4),
      child: Row(
        children: [
          IconButton(
            onPressed: onFilterTap,
            icon: const Icon(Icons.tune, color: Colors.white),
            style: IconButton.styleFrom(
              fixedSize: const Size(48, 48),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(

              onChanged: onChanged,
              style: const TextStyle(color: Colors.white),
              decoration:  InputDecoration(
                hintText:context.tr('search'),
                hintStyle: TextStyle(color: Colors.white),
                border: InputBorder.none,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: const Icon(Icons.search, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
