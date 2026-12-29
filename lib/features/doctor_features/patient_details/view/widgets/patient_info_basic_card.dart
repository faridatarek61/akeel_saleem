import 'package:akel_saleem/features/doctor_features/patient_details/model/patient_details_model.dart';
import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';

class PatientBasicInfoCard extends StatelessWidget {
  final PatientDetailsModel patient;

  const PatientBasicInfoCard({super.key, required this.patient});

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr('basicInfo'),
            style: AppTextStyles.font16W700black1A().copyWith(fontSize: 14),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              _InfoItem(
                label: context.tr('age'),
                value: '${patient.age} ${context.tr('yearUnit')}',
              ),
              _InfoItem(label: context.tr('gender'), value: patient.gender),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              _InfoItem(
                label: context.tr('phoneNumber'),
                value: patient.phone,
                isLtr: true,
              ),
              _InfoItem(label: context.tr('city'), value: patient.city),
            ],
          ),
        ],
      ),
    );
  }
}


class _InfoItem extends StatelessWidget {
  final String label;
  final String value;
  final bool isLtr;

  const _InfoItem({
    required this.label,
    required this.value,
    this.isLtr = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTextStyles.font16W500gray66(fontSize: 12),
          ),
          const SizedBox(height: 4),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              value,
              textDirection: isLtr ? TextDirection.ltr : null,
              style: AppTextStyles.font16W700black1A().copyWith(fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}