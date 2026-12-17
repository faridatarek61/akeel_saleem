import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';

class HomeInfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final double? width;

  const HomeInfoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      width: width,
      height: 115,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 23, color: ColorManager.primary),
          const SizedBox(height: 5),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.font16W700black1A(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.font16W500gray66(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}