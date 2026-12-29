import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';

import '../../model/doctor_profile_model.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'profile_section_title.dart';

class ProfileAvailabilityCard extends StatelessWidget {
  final List<DoctorAvailabilitySummary> summary;
  const ProfileAvailabilityCard({super.key, required this.summary});

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProfileSectionTitle(
            title: context.tr('availabilityTimes'),
            icon: Icons.access_time_rounded,
          ),
          const SizedBox(height: 12),
          if (summary.isEmpty)
            const Text(
              '—',
              style: TextStyle(color: ColorManager.gray66),
            )
          else
            for (int i = 0; i < summary.length; i++) ...[
              if (i != 0) const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    summary[i].daysLabel,
                    style: const TextStyle(
                      fontSize: 13,
                      color: ColorManager.gray66,
                    ),
                  ),
                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: Text(
                      summary[i].hoursLabel,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: ColorManager.black1A,
                      ),
                    ),
                  ),
                ],
              ),
            ],
        ],
      ),
    );
  }
}