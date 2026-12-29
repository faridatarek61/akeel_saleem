import 'package:akel_saleem/features/patient_features/prescription_details/view/widgets/doctor_precriptions_card.dart';
import 'package:akel_saleem/features/patient_features/prescription_details/view/widgets/dosage_card.dart';
import 'package:akel_saleem/features/patient_features/prescription_details/view/widgets/dosage_instrauctions_card.dart';
import 'package:akel_saleem/features/patient_features/prescription_details/view_model/cubit/prescription_details_cubit.dart';
import 'package:akel_saleem/features/patient_features/prescription_details/view_model/cubit/prescription_details_states.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_back_ground.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PrescriptionDetailsScreen extends StatelessWidget {
  final int prescriptionId;
  const PrescriptionDetailsScreen({super.key, required this.prescriptionId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PrescriptionDetailsCubit, PrescriptionDetailsStates>(
      builder: (context, state) {
        if (state is PrescriptionDetailsLoading ||
            state is PrescriptionDetailsInitial) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is PrescriptionDetailsError) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(context.tr('errorLoadingPrescription')),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => context
                      .read<PrescriptionDetailsCubit>()
                      .getPrescriptionDetails(prescriptionId),
                  child: Text(context.tr('retry')),
                ),
              ],
            ),
          );
        }

        final prescription = (state as PrescriptionDetailsSuccess).prescription;

        return CustomBackGround(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                SizedBox(height: 50,),
                DosageCard(prescription: prescription),
                SizedBox(height: 15,),
                DosageInstrauctionsCard(prescription: prescription),
                SizedBox(height: 15,),
                DoctorPrecriptionsCard(prescription: prescription),
              ],
            ),
          ),
        );
      },
    );
  }
}
