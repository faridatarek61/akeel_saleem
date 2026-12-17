import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class DoctorPriceTile extends StatelessWidget {
  final double price;
  const DoctorPriceTile({super.key, required this.price});

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Row(
        children: [
          Text(context.tr('sessionPrice'),
              style: AppTextStyles.font16W700black1A()),
          const Spacer(),
          Text(
            price.toStringAsFixed(0),
            style: AppTextStyles.font16W700black1A(color: ColorManager.primary),
          ),
          const SizedBox(width: 4),
  
          Text(context.tr('currency'),
              style: const TextStyle(color: ColorManager.borderColor)),
        ],
      ),
    );
  }
}