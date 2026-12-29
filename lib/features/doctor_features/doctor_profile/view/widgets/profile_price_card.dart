import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:akel_saleem/utils/style/color_manager.dart';
import 'profile_section_title.dart';

class ProfilePriceCard extends StatelessWidget {
  final double price;
  const ProfilePriceCard({super.key, required this.price});

  @override
  Widget build(BuildContext context) {
    final priceText =
    price == price.roundToDouble() ? price.toInt().toString() : price.toStringAsFixed(2);

    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProfileSectionTitle(
            title: context.tr('servicePrice'),
            icon: Icons.payments_outlined,
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.tr('sessionPriceLabel'),
                style: const TextStyle(fontSize: 13, color: ColorManager.gray66),
              ),
              Text(
                '$priceText ${context.tr('sarShort')}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: ColorManager.black1A,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}