
import 'package:akel_saleem/features/doctor_features/patient_details/model/patient_details_model.dart';
import 'package:akel_saleem/features/doctor_features/patient_details/view/widgets/show_prescription_sheet.dart';
import 'package:akel_saleem/features/doctor_features/patient_details/view/widgets/tile_decoration.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:flutter/material.dart';

class PrescriptionTile extends StatelessWidget {
  final PatientPrescriptionModel prescription;

  const PrescriptionTile({super.key, required this.prescription});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => showPrescriptionSheet(context, prescription),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: tileDecoration(),
        child: Row(
          children: [
            Text(
              prescription.code,
              textDirection: TextDirection.ltr,
              style: AppTextStyles.font16W700black1A().copyWith(fontSize: 12),
            ),
            const SizedBox(width: 10),
            Text(
              prescription.date,
              style: AppTextStyles.font16W500gray66(fontSize: 11),
            ),
            const Spacer(),
            const Icon(
              Icons.chevron_left,
              size: 18,
              textDirection: TextDirection.ltr,
            ),
          ],
        ),
      ),
    );
  }
}


