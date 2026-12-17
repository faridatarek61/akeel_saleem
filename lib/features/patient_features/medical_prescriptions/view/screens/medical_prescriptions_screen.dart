import 'package:akel_saleem/core/hanell_error/failure_view.dart';
import 'package:akel_saleem/features/patient_features/medical_prescriptions/view/widgets/medical_prescription_card.dart';
import 'package:akel_saleem/features/patient_features/medical_prescriptions/view_model/cubit/medical_prescription_cubit.dart';
import 'package:akel_saleem/features/patient_features/medical_prescriptions/view_model/cubit/medical_prescription_states.dart';
import 'package:akel_saleem/features/patient_features/my_bookings/view_model/cubit/appointment_cubit.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_back_ground.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MedicalPrescriptionsScreen extends StatelessWidget {
  const MedicalPrescriptionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomBackGround(
      isScrollable: false,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: ColorManager.primary,
        elevation: 0,
        centerTitle: true,
        title: Text(context.tr('myBookings'), style: AppTextStyles.font16W700black1A(color: ColorManager.whiteFF,fontSize: 18)),
      ),
      child: BlocBuilder<MedicalPrescriptionCubit, MedicalPrescriptionStates>(
        builder: (context, state) {
          if (state is MedicalPrescriptionLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is MedicalPrescriptionError) {
            return FailureView(
              failure: state.failure,
              onRetry: () => context.read<AppointmentCubit>().getAppointments(),
            );
          }

          if (state is MedicalPrescriptionSuccess) {
            if (state.prescriptions.isEmpty) {
              return Center(child: Text(context.tr('noBookings')));
            }

            final items = [...state.prescriptions];

            return RefreshIndicator(
              onRefresh: () =>
                  context.read<MedicalPrescriptionCubit>().getPrescriptions(),
              child: ListView.separated(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                itemCount: items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) =>
                    MedicalPrescriptionCard(prescription: items[index],),
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
