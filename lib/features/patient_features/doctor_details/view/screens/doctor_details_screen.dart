import 'package:akel_saleem/core/hanell_error/failure_view.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/view/widgets/appointment_picker_card.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/view/widgets/booking_type_section.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/view/widgets/doctor_about_card.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/view/widgets/doctor_info_card.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/view/widgets/doctor_price_tile.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/view_model/cubit/doctor_details_cubit.dart';
import 'package:akel_saleem/features/patient_features/doctor_details/view_model/cubit/doctor_details_states.dart';
import 'package:akel_saleem/features/patient_features/edit_appointment/view_model/cubit/edit_appointment_cubit.dart';
import 'package:akel_saleem/features/patient_features/edit_appointment/view_model/cubit/edit_appointment_states.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_back_ground.dart';
import 'package:akel_saleem/utils/custom_widgets/custom_button.dart';
import 'package:akel_saleem/utils/style/app_text_style.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../booking/view/widgets/screens/booking_screen.dart';



import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../model/date_model.dart';



class DoctorDetailsScreen extends StatelessWidget {
  const DoctorDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomBackGround(
      isScrollable: false,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          context.tr('doctorDetails'),
          style: AppTextStyles.font16W700black1A(),
        ),
      ),
      child: BlocBuilder<DoctorDetailsCubit, DoctorDetailsState>(
        buildWhen: (p, c) => p.status != c.status,
        builder: (context, state) {
          switch (state.status) {
            case DoctorDetailsStatus.loading:
              return const Center(child: CircularProgressIndicator());

            case DoctorDetailsStatus.failure:
              return FailureView(
                failure: state.failure!,
                onRetry: () => context.read<DoctorDetailsCubit>().retry(),
              );

            case DoctorDetailsStatus.success:
              final doctor = state.doctor!;

              return Column(
                children: [
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        DoctorInfoCard(doctor: doctor),
                        const SizedBox(height: 12),
                        DoctorPriceTile(price: doctor.sessionPrice),
                        const SizedBox(height: 12),
                        DoctorAboutCard(about: doctor.about),
                        const SizedBox(height: 12),
                        const AppointmentPicker(),
                        const SizedBox(height: 12),
                        const BookingTypeSelector(),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),

                    child: state.isEditing
                        ? const _EditButton()
                        : const _BookButton(),
                  ),
                ],
              );
          }
        },
      ),
    );
  }
}



class _BookButton extends StatelessWidget {
  const _BookButton();

  void _go(BuildContext context) {
    final s = context.read<DoctorDetailsCubit>().state;
    final doctor = s.doctor;
    final date = s.selectedDate;
    final slot = s.selectedSlot;
    final type = s.selectedBookingType;
    if (doctor == null || date == null || slot == null || type == null) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BookingScreen(
          doctor: doctor,
          date: date,
          slot: slot,
          bookingType: type,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DoctorDetailsCubit, DoctorDetailsState>(
      buildWhen: (p, c) => p.canSubmit != c.canSubmit,
      builder: (context, s) => CustomButton(
        text: context.tr('bookNow'),
        onPressed: s.canSubmit ? () => _go(context) : null,
      ),
    );
  }
}



class _EditButton extends StatelessWidget {
  const _EditButton();

  void _go(BuildContext context) {
    final s = context.read<DoctorDetailsCubit>().state;
    final appointmentId = s.appointmentId;
    final date = s.selectedDate;
    final slot = s.selectedSlot;
    final type = s.selectedBookingType;
    if (appointmentId == null || date == null || slot == null || type == null) {
      return;
    }

    context.read<EditBookingCubit>().editAppointment(
      slotId: appointmentId,
      date: date.apiDate,
      slot: '${slot.startTime} - ${slot.endTime}',
      bookingType: type.value,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditBookingCubit, EditAppointmentStates>(
      listener: (context, state) {
        if (state is EditAppointmentSuccess) {

          Navigator.pop(context, true);
        } else if (state is EditAppointmentError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: ColorManager.primary,
              content: Text(state.failure.message),
            ),
          );
        }
      },
      builder: (context, editState) {
        final saving = editState is EditAppointmentLoading;

        return BlocBuilder<DoctorDetailsCubit, DoctorDetailsState>(
          buildWhen: (p, c) => p.canSubmit != c.canSubmit,
          builder: (context, s) => CustomButton(
            text: saving ? context.tr('loading') : context.tr('editBooking'),

            onPressed: s.canSubmit && !saving ? () => _go(context) : null,
          ),
        );
      },
    );
  }
}