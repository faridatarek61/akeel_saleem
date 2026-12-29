
import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:flutter/material.dart';

class TitledTextCard extends StatelessWidget {
  final String title;
  final String text;

  const TitledTextCard({super.key, required this.title, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.font16W700black1A().copyWith(fontSize: 14),
        ),
        const SizedBox(height: 8),
        SectionCard(
          child: Text(
            text,
            style: AppTextStyles.font16W500gray66(fontSize: 13),
          ),
        ),
      ],
    );
  }
}