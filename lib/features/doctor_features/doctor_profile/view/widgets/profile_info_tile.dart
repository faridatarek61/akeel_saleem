import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:flutter/material.dart';

import 'package:akel_saleem/utils/style/color_manager.dart';

class ProfileInfoTile extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const ProfileInfoTile({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: ColorManager.primary),
          const SizedBox(height: 10),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: ColorManager.black1A,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: ColorManager.gray66,
            ),
          ),
        ],
      ),
    );
  }
}