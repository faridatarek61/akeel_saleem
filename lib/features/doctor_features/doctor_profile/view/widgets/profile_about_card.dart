import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:akel_saleem/utils/style/color_manager.dart';
import 'profile_section_title.dart';

class ProfileAboutCard extends StatelessWidget {
  final String bio;
  const ProfileAboutCard({super.key, required this.bio});

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProfileSectionTitle(
            title: context.tr('aboutSection'),
            icon: Icons.info_outline_rounded,
          ),
          const SizedBox(height: 10),
          Text(
            bio.isEmpty ? '—' : bio,
            style: const TextStyle(
              fontSize: 13,
              height: 1.7,
              color: ColorManager.gray66,
            ),
          ),
        ],
      ),
    );
  }
}