import 'package:akel_saleem/features/patient_features/doctor_details/model/date_model.dart';
import 'package:akel_saleem/features/patient_features/medical_prescriptions/model/medical_prescription_model.dart';
import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:akel_saleem/utils/image_assets_manager.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class DoctorPrecriptionsCard extends StatelessWidget {
  final PrescriptionModel prescription;

  const DoctorPrecriptionsCard({super.key, required this.prescription});

  @override
  Widget build(BuildContext context) {
    return SectionCard(child:  Column(
      children: [
        Row(
          children: [
            CircleAvatar(
              backgroundColor: ColorManager.linear3,
              radius: 20,
              child: Image.asset(
                ImageAssets.doctors_icon,
                width: 27,
                height: 27,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr('treatingDoctor'),
                    style: AppTextStyles.font16W700black1A(),
                  ),
                ],
              ),
            ),

          ],
        ),
        Divider(height: 24,color: ColorManager.grayB3.withOpacity(0.5),),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [

                Expanded(child: Text("${prescription.doctor.name}",style: AppTextStyles.font16W700black1A(color: ColorManager.primary ),)),

              ],
            )
            ,
            Text(
              "${prescription.doctor.specialty}",
              style: AppTextStyles.font16W500gray66(fontSize: 16),
            ),

          ],
        ),
      ],
    ),);
  }
}
