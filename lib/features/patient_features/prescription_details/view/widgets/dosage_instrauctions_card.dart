import 'package:akel_saleem/features/patient_features/doctor_details/model/date_model.dart' show DateX;
import 'package:akel_saleem/features/patient_features/medical_prescriptions/model/medical_prescription_model.dart';
import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:akel_saleem/utils/image_assets_manager.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class DosageInstrauctionsCard extends StatelessWidget {
  final PrescriptionModel prescription;

  const DosageInstrauctionsCard({super.key, required this.prescription});

  @override
  Widget build(BuildContext context) {
    return SectionCard(child:  Column(
      children: [
        Row(
          children: [
            CircleAvatar(
              backgroundColor: ColorManager.linear3,
              radius: 20,
              child: const Icon(
                Icons.info_outline,
                size: 25,
                color: ColorManager.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr('dosageInstructions'),
                    style: AppTextStyles.font16W700black1A(),
                  ),
                ],
              ),
            ),

          ],
        ),
        Divider(height: 24,color: ColorManager.grayB3.withOpacity(0.5),),
        Row(
          children: [
            Text(
              context.tr('dosageLabel'),
              style: AppTextStyles.font16W500gray66(fontWeight: FontWeight.w600),
            ),
            Spacer(),
            Text("${prescription.dosageText}",style: AppTextStyles.font16W700black1A(color: ColorManager.primary ),),
          ],
        ),
        const SizedBox(height:5),
        Row(
          children: [
            Text(
              context.tr('frequencyLabel'),
              style: AppTextStyles.font16W500gray66(fontWeight: FontWeight.w600),
            ),
            Spacer(),
            Text("${prescription.frequency}",style: AppTextStyles.font16W700black1A(color: ColorManager.primary ),),
          ],
        ),
        const SizedBox(height:5),
        Row(
          children: [
            Text(
              context.tr('durationLabel'),
              style: AppTextStyles.font16W500gray66(fontWeight: FontWeight.w600),
            ),
            Spacer(),
            Text("${prescription.duration}",style: AppTextStyles.font16W700black1A(color: ColorManager.primary ),),
          ],
        ),
        const SizedBox(height:5),
        Row(
          children: [
            Text(
              context.tr('intakeTimeLabel'),
              style: AppTextStyles.font16W500gray66(fontWeight: FontWeight.w600),
            ),
            Spacer(),
            Text("${prescription.intakeTime}",style: AppTextStyles.font16W700black1A(color: ColorManager.primary ),),
          ],
        ),



      ],
    ),);
  }
}
