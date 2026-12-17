import 'package:akel_saleem/features/patient_features/doctor_details/model/date_model.dart';
import 'package:akel_saleem/features/patient_features/medical_prescriptions/model/medical_prescription_model.dart';
import 'package:akel_saleem/features/patient_features/medical_prescriptions/view_model/cubit/medical_prescription_cubit.dart';
import 'package:akel_saleem/utils/custom_widgets/white_section_card.dart';
import 'package:akel_saleem/utils/image_assets_manager.dart';
import 'package:akel_saleem/utils/routes/app_routes.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../utils/style/color_manager.dart' show ColorManager;

class MedicalPrescriptionCard extends StatelessWidget {
  final PrescriptionModel prescription;

  const MedicalPrescriptionCard({super.key, required this.prescription});

  @override
  Widget build(BuildContext context) {




    return GestureDetector(
      onTap: () async {
        final deleted = await Navigator.pushNamed(
          context,
          AppRoutes.PrescriptionDetailscreen,
          arguments: prescription.id,
        );
        if (deleted == true && context.mounted) {
          context.read<MedicalPrescriptionCubit>().getPrescriptions();
        }
      },
      child:SectionCard(child:  Column(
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
                      " ${prescription.brandName} ${(prescription.displayName) }"
                      ,
                      style: AppTextStyles.font16W700black1A(),
                    ),
                  ],
                ),
              ),

            ],
          ),
          const Divider(height: 24),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [

                  Expanded(child: Text(" ${prescription.dosageText} - ${prescription.frequency}",style: AppTextStyles.font16W700black1A(color: ColorManager.primary ),)),
                  CircleAvatar(
                    backgroundColor: ColorManager.binkF8,
                    child: Icon(
                      Icons.arrow_forward_outlined,
                      color: ColorManager.primary,
                    ),
                  ),
                ],
              ),
              Text(
                " ${prescription.doctor.name} . ${prescription.date.apiDate}",
                style: AppTextStyles.font16W500gray66(fontSize: 14),
              ),

            ],
          ),
        ],
      ),),
    );
  }
}