import 'package:akel_saleem/features/patient_features/doctor_details/model/date_model.dart';
import 'package:akel_saleem/features/patient_features/medical_prescriptions/model/medical_prescription_model.dart';
import 'package:akel_saleem/utils/image_assets_manager.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';

import '../../../../../utils/custom_widgets/white_section_card.dart';

class DosageCard extends StatelessWidget {
  final PrescriptionModel prescription;
  const DosageCard({super.key, required this.prescription});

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
                ImageAssets.menuIcon,
                width: 30,
                height: 30,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    " ${prescription.brandName} ${(prescription.displayName) }"
                    ,
                    style: AppTextStyles.font16W700black1A(),
                  ),
                  const SizedBox(height:5),

                  Text(" ${prescription.dosageText} - ${prescription.frequency}",style: AppTextStyles.font16W700black1A(color: ColorManager.primary ),),

                ],
              ),
            ),

          ],
        ),

      ],
    ),);
  }
}
