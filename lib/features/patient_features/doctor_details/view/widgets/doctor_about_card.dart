import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class DoctorAboutCard extends StatelessWidget {
  final String about;
  const DoctorAboutCard({super.key, required this.about});

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.tr('aboutDoctor'),
              style: AppTextStyles.font16W700black1A()),
          const SizedBox(height: 10),
          Text(
            about,
            textAlign: TextAlign.justify,
            style: const TextStyle(height: 1.7, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}